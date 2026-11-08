# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import logging
from typing import List

from ml_collections import ConfigDict

import prompts
from domains import Domain
from gpt_client import GPTClient
from pddl_utils import (
    validate_problem_pddl,
    get_problem_object_domain_constant_collisions,
    get_problem_object_template_mismatches,
    get_problem_undeclared_symbol_references,
)
from utils import wrap_code, extract_code, careful_extract


def _validate_problem_translation_candidate(
        problem_pddl: str,
        target_domain_pddl: str,
        target_problem_template_pddl: str,
) -> str | None:
    error_parts: list[str] = []

    object_mismatches = get_problem_object_template_mismatches(problem_pddl, target_problem_template_pddl)
    if object_mismatches['missing_objects'] or object_mismatches['extra_objects']:
        error_parts.append(
            "Object mismatch: "
            f"missing={object_mismatches['missing_objects']}; extra={object_mismatches['extra_objects']}"
        )

    collisions = get_problem_object_domain_constant_collisions(problem_pddl, target_domain_pddl)
    if collisions:
        error_parts.append(
            "Domain constant misuse: " + ", ".join(collisions)
        )

    undeclared_references = get_problem_undeclared_symbol_references(problem_pddl, domain_pddl=target_domain_pddl)
    if undeclared_references:
        error_parts.append(
            "Undeclared symbols: " + ", ".join(undeclared_references)
        )

    try:
        validate_problem_pddl(problem_pddl, domain_pddl=target_domain_pddl)
    except Exception as exc:
        if _is_known_disjunctive_goal_parser_limitation(exc):
            if _basic_problem_pddl_sanity(problem_pddl):
                return None if not error_parts else "\n".join(error_parts)
        error_parts.append(f"Problem PDDL failed validation: {exc}")

    if error_parts:
        return "\n".join(error_parts)
    return None


def _is_known_disjunctive_goal_parser_limitation(exc: Exception) -> bool:
    if exc.__class__.__name__ != 'UnexpectedToken':
        return False
    msg = str(exc).lower()
    return "domain__name', 'or'" in msg or ("'or'" in msg and "goal" in msg)


def _basic_problem_pddl_sanity(problem_pddl: str) -> bool:
    text = problem_pddl.strip()
    lower = text.lower()
    if not lower.startswith('(define'):
        return False
    required_sections = ('(:domain', '(:init', '(:goal')
    if any(section not in lower for section in required_sections):
        return False
    depth = 0
    for ch in text:
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth < 0:
                return False
    return depth == 0


def _repair_problem_translation_candidate(
        gpt_client: GPTClient,
        system_prompt: str,
        few_shot_messages: list[dict[str, str]],
        target_domain_nl: str,
        target_problem_nl: str,
        target_problem_template_pddl: str,
        target_domain_pddl: str,
        previous_candidate: str,
        error_msg: str,
) -> str | None:
    maybe_target_domain_pddl = f"\nDomain PDDL:\n{wrap_code(target_domain_pddl, lang='pddl')}" if target_domain_pddl else ""
    repair_prompt = prompts.PROBLEM_TRANSLATION_REPAIR_USER_INPUT_TEMPLATE.format(
        error_msg=error_msg,
        previous_candidate=previous_candidate,
        target_domain_nl=target_domain_nl,
        maybe_target_domain_pddl=maybe_target_domain_pddl,
        target_problem_nl=target_problem_nl,
        target_problem_template_pddl=target_problem_template_pddl,
        domain_constants_hint=_extract_domain_constants_hint(target_domain_pddl),
    )
    conv_id, _ = gpt_client.make_new_chat(system_message=system_prompt)
    gpt_client.add_chat_messages(conv_id, few_shot_messages)
    _, gpt_output, _ = gpt_client.complete_one_chat(conv_id, repair_prompt)
    return careful_extract(gpt_output, lang='pddl')


def _extract_domain_constants_hint(domain_pddl: str) -> str:
    try:
        from pddl_utils import _extract_typed_section_names  # local import for reuse without exporting private helper
        constants = sorted(_extract_typed_section_names(domain_pddl, ':constants'))
    except Exception:
        constants = []
    return ", ".join(constants) if constants else "(none detected)"

def generate_exact_n_problem_translation_candidates(
        *,
        n_candidates: int,
        **kwargs
) -> List[str | None]:
    gen_list = []
    for tries in range(3):
        remaining_candidates = n_candidates - len(gen_list)
        if remaining_candidates <= 0:
            break
        candidates = generate_problem_translation_candidates(
            n_candidates=remaining_candidates,
            **kwargs
        )
        gen_list.extend(candidates)
    if len(gen_list) < n_candidates:
        logging.warning(
            f"Could not generate {n_candidates} problem translation candidates. Only {len(gen_list)} were generated."
        )
    return gen_list


def generate_problem_translation_candidates(
        gpt_client: GPTClient,
        context_domain: Domain,
        target_domain: Domain,
        task_index: int,
        n_candidates: int,
        logprob_selection: bool,
        logprob_candidates: int,
        add_domain_proposal: bool,
        one_domain_per_candidate: bool,
        exp_flags: ConfigDict,
) -> List[str]:
    assert context_domain.name == 'blocksworld', "Only blocksworld is supported to be the context domain."
    if logprob_selection:
        assert n_candidates < logprob_candidates, "The number of candidates should be less than the number of logprob candidates."
        assert gpt_client.is_openai_model(), "Logprob selection is only supported for OpenAI Models."
    assert not (
            logprob_selection and one_domain_per_candidate), "Either logprob_selection or one_domain_per_candidate should be False."
    generation_candidates = n_candidates if not logprob_selection else logprob_candidates
    problem_pddl, problem_nl, problem_pddl_template = target_domain.get_task(task_index)
    if add_domain_proposal:
        n_domain_candidates = generation_candidates if one_domain_per_candidate else 1
        generated_domains = generate_domain_translation_candidates(
            gpt_client=gpt_client,
            context_domain=context_domain,
            target_domain=target_domain,
            task_index=task_index,
            n_candidates=n_domain_candidates,
            exp_flags=exp_flags
        )
        target_domain_proposed_pddls = [wrap_code(domain, lang='pddl') for domain in generated_domains]
    else:
        target_domain_proposed_pddls = [wrap_code(target_domain.get_domain_pddl(), lang='pddl')]
    assert len(target_domain_proposed_pddls) == 1 or len(target_domain_proposed_pddls) == generation_candidates
    final_gpt_outputs = []
    for target_domain_proposed_pddl in target_domain_proposed_pddls:
        candidates_to_generate = generation_candidates if len(target_domain_proposed_pddls) == 1 else 1
        system_prompt, few_shot_messages, user_input = prompts.get_problem_translation_messages(
            target_domain_nl=wrap_code(target_domain.get_domain_nl(), lang='markdown'),
            target_problem_nl=wrap_code(problem_nl, lang='markdown'),
            target_problem_template_pddl=wrap_code(problem_pddl_template, lang='pddl'),
            target_domain_pddl=target_domain_proposed_pddl,
        )
        conv_id, _ = gpt_client.make_new_chat(system_message=prompts.PROBLEM_TRANSLATION_SYSTEM_MESSAGE)
        gpt_client.add_chat_messages(conv_id, few_shot_messages)
        if candidates_to_generate == 1:
            conv_id, gpt_output, aux = gpt_client.complete_one_chat(conv_id, user_input)
            gpt_outputs = [gpt_output]
        else:
            conv_ids, gpt_outputs, aux = gpt_client.complete_n_chats(conv_id, user_input, candidates_to_generate,
                                                                     temp=0.7)

        if logprob_selection:
            logprobs = aux['logprob_means']
            logprob_indices = sorted(range(len(logprobs)), key=lambda i: logprobs[i], reverse=True)
            gpt_outputs = [gpt_outputs[i] for i in logprob_indices[:n_candidates]]
        final_gpt_outputs.extend(gpt_outputs)

    assert len(final_gpt_outputs) <= n_candidates
    # Verify that the generated PDDL is valid
    valid_problems = []
    for output in final_gpt_outputs:
        try:
            extracted_pddl = careful_extract(output, lang='pddl')
            validation_domain_pddl = careful_extract(target_domain_proposed_pddl, lang='pddl')
            validation_error = _validate_problem_translation_candidate(
                extracted_pddl,
                validation_domain_pddl,
                problem_pddl_template,
            )
            if validation_error is not None:
                repaired_pddl = _repair_problem_translation_candidate(
                    gpt_client=gpt_client,
                    system_prompt=prompts.PROBLEM_TRANSLATION_SYSTEM_MESSAGE,
                    few_shot_messages=few_shot_messages,
                    target_domain_nl=wrap_code(target_domain.get_domain_nl(), lang='markdown'),
                    target_problem_nl=wrap_code(problem_nl, lang='markdown'),
                    target_problem_template_pddl=wrap_code(problem_pddl_template, lang='pddl'),
                    target_domain_pddl=validation_domain_pddl,
                    previous_candidate=extracted_pddl,
                    error_msg=validation_error,
                )
                if repaired_pddl is None:
                    raise ValueError(validation_error)
                repaired_validation_error = _validate_problem_translation_candidate(
                    repaired_pddl,
                    validation_domain_pddl,
                    problem_pddl_template,
                )
                if repaired_validation_error is not None:
                    raise ValueError(repaired_validation_error)
                extracted_pddl = repaired_pddl
            valid_problems.append(extracted_pddl)
        except Exception as e:
            logging.warning(
                "Invalid generated problem PDDL candidate. Skipping output:\n%s\nError: %s",
                output,
                e,
            )

    return valid_problems


def generate_domain_translation_candidates(
        gpt_client: GPTClient,
        context_domain: Domain,
        target_domain: Domain,
        task_index: int,
        n_candidates: int,
        exp_flags: ConfigDict,
) -> List[str]:
    assert context_domain.name == 'blocksworld', "Only blocksworld is supported to be the context domain."
    system_prompt, few_shot_messages, user_input = prompts.get_domain_translation_messages(
        context_domain_nl=wrap_code(context_domain.get_domain_nl(), lang='markdown'),
        context_problem_nl=wrap_code(context_domain.get_task_nl(0), lang='markdown'),
        context_domain_template_pddl=wrap_code(context_domain.get_domain_template_pddl(), lang='pddl'),
        context_domain_pddl=wrap_code(context_domain.get_domain_pddl(), lang='pddl'),
        target_domain_nl=wrap_code(target_domain.get_domain_nl(), lang='markdown'),
        target_problem_nl=wrap_code(target_domain.get_task_nl(task_index), lang='markdown'),
        target_domain_template_pddl=wrap_code(target_domain.get_domain_template_pddl(), lang='pddl'),
    )
    conv_id, _ = gpt_client.make_new_chat(system_message=prompts.DOMAIN_TRANSLATION_SYSTEM_MESSAGE)
    gpt_client.add_chat_messages(conv_id, few_shot_messages)
    if n_candidates == 1:
        conv_id, gpt_output, _ = gpt_client.complete_one_chat(conv_id, user_input)
        gpt_outputs = [gpt_output]
    else:
        conv_ids, gpt_outputs, _ = gpt_client.complete_n_chats(conv_id, user_input, n_candidates, temp=0.7)

    pddl_codes = [careful_extract(output, lang='pddl') for output in gpt_outputs]
    return pddl_codes


def translate_problems_given_one_task(
        gpt_client: GPTClient,
        domain_pddl: str,
        domain_nl: str,
        context_problem_pddl: str,
        context_problem_nl: str,
        context_problem_template_pddl: str,
        target_problem_nls: List[str],
        target_problem_templates: List[str],
) -> List[str]:
    system_message = prompts.PROBLEM_TRANSLATION_SYSTEM_MESSAGE
    # Keep one result per target task. A failed translation is represented by
    # None so final scoring can mark that task invalid without shifting later
    # translations onto the wrong ground-truth task.
    results: List[str | None] = []
    for target_problem_nl, target_problem_template in zip(target_problem_nls, target_problem_templates):
        generated_problem: str | None = None
        try:
            prompt = prompts.ONE_SHOT_PROBLEM_TRANSLATION_PROMPT.format(
                domain_nl=wrap_code(domain_nl, lang='markdown'),
                domain_pddl=wrap_code(domain_pddl, lang='pddl'),
                context_problem_nl=wrap_code(context_problem_nl, lang='markdown'),
                context_problem_pddl=wrap_code(context_problem_pddl, lang='pddl'),
                context_problem_template_pddl=wrap_code(context_problem_template_pddl, lang='pddl'),
                target_problem_nl=wrap_code(target_problem_nl, lang='markdown'),
                target_problem_template_pddl=wrap_code(target_problem_template, lang='pddl'),
            )
            conv_id, _ = gpt_client.make_new_chat(system_message=system_message)
            conv_id, gpt_output, _ = gpt_client.complete_one_chat(conv_id, prompt)
            generated_pddl = careful_extract(gpt_output, lang='pddl')
            if generated_pddl is not None:
                validation_error = _validate_problem_translation_candidate(
                    generated_pddl,
                    domain_pddl,
                    target_problem_template,
                )
                if validation_error is not None:
                    repaired_pddl = _repair_problem_translation_candidate(
                        gpt_client=gpt_client,
                        system_prompt=system_message,
                        few_shot_messages=[],
                        target_domain_nl=wrap_code(domain_nl, lang='markdown'),
                        target_problem_nl=wrap_code(target_problem_nl, lang='markdown'),
                        target_problem_template_pddl=wrap_code(target_problem_template, lang='pddl'),
                        target_domain_pddl=domain_pddl,
                        previous_candidate=generated_pddl,
                        error_msg=validation_error,
                    )
                    if repaired_pddl is not None:
                        repaired_validation_error = _validate_problem_translation_candidate(
                            repaired_pddl,
                            domain_pddl,
                            target_problem_template,
                        )
                        if repaired_validation_error is None:
                            generated_problem = repaired_pddl
                        else:
                            logging.warning(f"Repaired problem translation candidate is still invalid: {repaired_validation_error}")
                    elif repaired_pddl is None:
                        logging.warning(f"Could not repair invalid problem translation candidate: {validation_error}")
                else:
                    generated_problem = generated_pddl
            else:
                logging.warning(f"extract_pddl returned None for problem translation")
        except Exception as e:
            logging.warning(f"Error generating problem translation: {e}")
        results.append(generated_problem)
    return results
