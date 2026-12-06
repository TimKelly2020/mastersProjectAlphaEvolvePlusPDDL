# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

import copy
import ast
import os
import time
import numpy as np
import random
from absl import app
from ml_collections.config_dict import ConfigDict
from ml_collections import config_flags
import uuid
import logging
from gpt_client import GPTClient, GPTConfig
from domains import Domain, PDDLEnv
from planning import evaluate_action_level_planning, PlanningStrategy, evaluate_planning_on_problem_candidates, \
    evaluate_all_tasks
import coloredlogs
import json
import wandb

from problem_domain_translation import translate_problems_given_one_task, \
    generate_exact_n_problem_translation_candidates

_CONFIG = config_flags.DEFINE_config_dict(
    'cfg',
    ConfigDict(dict(
        run_id=str(uuid.uuid4())[:8],
        debug=False,
        data_path='./llm_pddl_planning/data',
        exp_path='./llm_pddl_planning/experiments',
        log_prefix="test",
        seed=42,
        gpt_args=dict(
            api_key="your-openai-api-key",
            model_name='gpt-4-1106-preview',
            base_url='',
        ),
        env_args=dict(
            fd_py_path='/path/to/downward/fast-downward.py',
            fd_search_time_limit=60,
            val_bin_path='/path/to/VAL/build/linux64/Release/bin/Validate',
        ),
        planning_strategy_args=dict(
            turns=4,  # How many turns to use for the conversation with LLM
            best_of_n=5,  # How many samples to generate from LLM and choose the best one
        ),
        problem_translation_args=dict(
            active=True,  # Whether to generate problem translation candidates, or use the target problem
            n_candidates=5,  # Number of candidates to generate
            one_domain_per_candidate=True,
            logprob_selection=False,
            # Whether to use logprob for selecting the best candidate among logprob_candidates candidates
            logprob_candidates=0,
            add_domain_proposal=False,  # Whether to add a domain proposal before the problem translation candidates
        ),
        target_data_dir='ood_domains',
        experiment_mode='standard',
        resume_continual=False,
        continual_input='template',
        continual_include_description=False,
        continual_feedback='trace',
        continual_infer_predicates=False,
        continual_score='legacy',
        continual_sequential_goals=False,
        continual_walk_strategy='initial',
        continual_walk_count=2,
        continual_walk_length=5,
        continual_heldout_walk_count=2,
        max_tasks=5,  # Maximum number of tasks to evaluate
        context_domain_name='blocksworld', # This is strict, all the prompts are based on blocksworld
        target_domain_name='grippers',
        wandb_args=dict(
            project="llm-planning",
            entity="your-wandb-entity",
        ),
        exp_flags=dict(
            run_exp_dir='',
            random_walk_count=100,
            random_walk_batch_size=5,
        ),
        search_args=dict(
            time_limit_seconds=120,  # Time limit for translation in seconds
            search_procedure='evolve' # 'evolve' or 'greedy'
        )
    ))
)


def _validate_continual_resume(cfg, log_path):
    if not os.path.exists(log_path):
        run_dir = os.path.dirname(log_path)
        if any(name.startswith("continual_") for name in os.listdir(run_dir)):
            raise ValueError("Cannot verify existing continual results without their run log")
        return
    recorded = None
    with open(log_path, encoding="utf-8") as file:
        for line in file:
            marker = "Running with config: "
            if marker in line:
                recorded = ast.literal_eval(line.split(marker, 1)[1].strip())
    if recorded is None:
        raise ValueError("Cannot verify continual resume configuration from the run log")
    current = cfg.to_dict()
    keys = ("experiment_mode", "target_data_dir", "target_domain_name", "data_path",
            "seed", "max_tasks", "planning_strategy_args", "env_args", "exp_flags",
            "continual_input", "continual_include_description", "continual_feedback", "continual_infer_predicates",
            "continual_score", "continual_walk_strategy", "continual_walk_count",
            "continual_walk_length", "continual_heldout_walk_count", "continual_sequential_goals")
    legacy_defaults = {"continual_input": "template", "continual_include_description": False, "continual_feedback": "trace",
                       "continual_infer_predicates": False, "continual_score": "legacy",
                       "continual_walk_strategy": "initial", "continual_walk_count": 2,
                       "continual_walk_length": 5, "continual_heldout_walk_count": 2,
                       "continual_sequential_goals": False}
    mismatches = [key for key in keys
                  if recorded.get(key, legacy_defaults.get(key)) != current.get(key)]
    for section, fields in (
        ("gpt_args", ("model_name", "base_url")),
        ("search_args", ("search_procedure",)),
    ):
        for field in fields:
            if recorded[section].get(field) != current[section].get(field):
                mismatches.append(f"{section}.{field}")
    if mismatches:
        raise ValueError(f"Cannot resume with changed configuration: {', '.join(mismatches)}")


def run(cfg):
    run_started_at = time.perf_counter()
    timings = {}
    run_exp_dir = os.path.join(cfg.exp_path, f"{cfg.log_prefix}/seed_{cfg.seed}")
    os.makedirs(run_exp_dir, exist_ok=True)
    if cfg.experiment_mode == 'continual' and cfg.resume_continual:
        _validate_continual_resume(cfg, os.path.join(run_exp_dir, "run.log"))

    # Initialize root logger
    root_logger = logging.getLogger()
    root_logger.handlers.clear()
    root_logger.setLevel(logging.INFO)

    # Record full run in the experiment folder (INFO and above)
    log_path = os.path.join(run_exp_dir, "run.log")
    file_handler = logging.FileHandler(log_path, mode='a')
    file_handler.setLevel(logging.INFO)
    file_formatter = logging.Formatter("%(asctime)s - %(name)s - %(levelname)s - %(message)s")
    file_handler.setFormatter(file_formatter)
    root_logger.addHandler(file_handler)

    # Set console stream handler to WARNING to keep the terminal focused
    coloredlogs.install(level="WARNING", logger=root_logger)

    # Stop HTTP request logging flood from third-party libraries
    logging.getLogger("httpx").setLevel(logging.WARNING)
    logging.getLogger("httpcore").setLevel(logging.WARNING)
    logging.getLogger("openai").setLevel(logging.WARNING)

    logged_config = cfg.to_dict()
    if cfg.experiment_mode == 'continual' and logged_config['gpt_args'].get('api_key'):
        logged_config['gpt_args']['api_key'] = '<REDACTED>'
    logging.info(f"Running with config: {logged_config}")
    logging.info(f"Domain: {cfg.target_domain_name}, Seed: {cfg.seed}")
    if cfg.experiment_mode == 'standard':
        assert cfg.context_domain_name == 'blocksworld', "Context domain must be blocksworld"
        assert cfg.context_domain_name != cfg.target_domain_name, "Context and target domains must be different."
    _seed_all(cfg.seed)
    summary_log_path = os.path.join(run_exp_dir, "summary_logs.json")
    if os.path.exists(summary_log_path):
        logging.warning(
            f"Summary log path already exists: {summary_log_path}, either delete it or change the prefix or seed"
        )
        exit(0)
    # wandb_run = _config_wandb(cfg)

    if cfg.experiment_mode == 'continual':
        from continual_learning import _persist, build_template, evaluate_final_random_walks, run_task, save_chats
        from correspondence_search import run_correspondence_task
        from sequential_search import run_sequential_task

        if cfg.continual_score not in ("legacy", "correspondence", "paired_validation"):
            raise ValueError(f"Unknown continual score: {cfg.continual_score}")
        if cfg.continual_score == "paired_validation" and cfg.continual_feedback != "validation":
            raise ValueError("Paired validation requires validation feedback")
        if cfg.continual_score == "correspondence" and cfg.continual_feedback != "trace":
            raise ValueError("Correspondence search requires trace feedback")
        if cfg.continual_sequential_goals and (cfg.continual_score == "legacy" or cfg.max_tasks != 1
                                              or cfg.continual_input != "template"):
            raise ValueError("Sequential goals require template input, one task and paired search")

        continual_summary_path = os.path.join(run_exp_dir, "continual_summary.json")
        if os.path.exists(continual_summary_path) and not cfg.resume_continual:
            raise FileExistsError(f"Continual experiment already exists: {continual_summary_path}")
        previous_summary = None
        if os.path.exists(continual_summary_path):
            with open(continual_summary_path, encoding="utf-8") as file:
                previous_summary = json.load(file)
            if (previous_summary.get("status", "completed") == "completed"
                    and len(previous_summary["tasks"]) == cfg.max_tasks):
                logging.info("Continual experiment already completed; preserving its results.")
                return
        if cfg.target_domain_name in ('canonical', 'canonical_countable'):
            data_root = os.path.join(cfg.data_path, 'connectR_Project')
        else:
            data_root = os.path.join(cfg.data_path, cfg.target_data_dir)
        target_domain = Domain(data_root, cfg.target_domain_name)
        true_domain = target_domain.get_domain_pddl()
        raw_template = target_domain.get_domain_template_pddl()
        template = (raw_template if cfg.continual_infer_predicates else
                    build_template(true_domain, raw_template))
        if cfg.continual_input not in ('template', 'description'):
            raise ValueError(f"Unknown continual input: {cfg.continual_input}")
        description = target_domain.get_domain_nl() if (
            cfg.continual_input == 'description' or cfg.continual_include_description) else None
        env = PDDLEnv(**cfg.env_args)
        client = GPTClient(GPTConfig(**cfg.gpt_args))
        task_summaries = list(previous_summary["tasks"]) if previous_summary else []
        previous_elapsed = previous_summary.get("elapsed_seconds", 0.0) if previous_summary else 0.0
        for task_index in range(cfg.max_tasks):
            if task_index < len(task_summaries):
                continue
            with open(target_domain.get_task_file(task_index), encoding="utf-8") as file:
                problem = file.read()
            task_path = os.path.join(run_exp_dir, f"continual_task_{task_index}.json")
            task_runner = (run_sequential_task if cfg.continual_sequential_goals else
                           run_correspondence_task if cfg.continual_score in ("correspondence", "paired_validation")
                           else run_task)
            correspondence_options = ({
                "walk_strategy": cfg.continual_walk_strategy,
                "walk_count": cfg.continual_walk_count,
                "walk_length": cfg.continual_walk_length,
                "heldout_walk_count": cfg.continual_heldout_walk_count,
            } if cfg.continual_score in ("correspondence", "paired_validation") else {})
            if cfg.continual_sequential_goals:
                with open(os.path.join(target_domain.domain_dir, "goals.json"), encoding="utf-8") as file:
                    correspondence_options["goals"] = json.load(file)
                with open(os.path.join(target_domain.domain_dir, "heldout_problems.json"), encoding="utf-8") as file:
                    heldout_paths = json.load(file)
                if not heldout_paths or any(os.path.basename(path) != path for path in heldout_paths):
                    raise ValueError("Held-out problem filenames must be local and nonempty")
                correspondence_options["heldout_problems"] = []
                for heldout_path in heldout_paths:
                    with open(os.path.join(target_domain.domain_dir, heldout_path), encoding="utf-8") as file:
                        correspondence_options["heldout_problems"].append(file.read())
            correspondence_options["description"] = description
            task_result = task_runner(
                true_domain=true_domain, template=template, problem=problem,
                client=client, env=env, search=cfg.search_args.search_procedure,
                turns=cfg.planning_strategy_args.turns,
                best_of_n=cfg.planning_strategy_args.best_of_n,
                time_limit_seconds=cfg.search_args.time_limit_seconds,
                output_path=task_path, seed=cfg.seed + task_index, resume=cfg.resume_continual,
                chat_dir=os.path.join(run_exp_dir, "chats"),
                feedback_mode=cfg.continual_feedback,
                infer_predicates=cfg.continual_infer_predicates,
                **correspondence_options,
            )
            random_walk_evaluation = task_result.get("random_walk_evaluation")
            if random_walk_evaluation is None or random_walk_evaluation["status"] == "failed":
                random_walk_evaluation = evaluate_final_random_walks(
                    result=task_result, true_domain=true_domain, problem=problem,
                    env=env, exp_flags=cfg.exp_flags, output_path=task_path,
                )
            task_summaries.append({
                "task_index": task_index,
                "status": task_result["status"],
                "goal_reached": task_result["goal_reached"],
                "elapsed_seconds": task_result["elapsed_seconds"],
                "elapsed_time_incomplete": task_result.get("elapsed_time_incomplete", False),
                "trace_file": os.path.basename(task_path),
                "random_walk_evaluation": random_walk_evaluation,
                "goals_completed": task_result.get("goals_completed", []),
            })
            _persist(continual_summary_path, {
                "status": "in_progress", "experiment_mode": cfg.experiment_mode,
                "search": cfg.search_args.search_procedure, "tasks": task_summaries,
                "input_mode": cfg.continual_input, "feedback_mode": cfg.continual_feedback,
                "infer_predicates": cfg.continual_infer_predicates,
                "score_mode": cfg.continual_score, "walk_strategy": cfg.continual_walk_strategy,
                "sequential_goals": cfg.continual_sequential_goals,
                "elapsed_seconds": previous_elapsed + time.perf_counter() - run_started_at,
                "elapsed_time_incomplete": cfg.resume_continual,
                "llm_timing": client.timing_summary(),
                "llm_timing_since_resume_only": cfg.resume_continual,
            })
        save_chats(client, os.path.join(run_exp_dir, "chats"))
        _persist(continual_summary_path, {
            "status": "completed", "experiment_mode": cfg.experiment_mode,
            "search": cfg.search_args.search_procedure, "tasks": task_summaries,
            "input_mode": cfg.continual_input, "feedback_mode": cfg.continual_feedback,
            "infer_predicates": cfg.continual_infer_predicates,
            "score_mode": cfg.continual_score, "walk_strategy": cfg.continual_walk_strategy,
            "sequential_goals": cfg.continual_sequential_goals,
            "elapsed_seconds": previous_elapsed + time.perf_counter() - run_started_at,
            "elapsed_time_incomplete": cfg.resume_continual,
            "llm_timing": client.timing_summary(),
            "llm_timing_since_resume_only": cfg.resume_continual,
        })
        return
    if cfg.experiment_mode != 'standard':
        raise ValueError(f"Unknown experiment mode: {cfg.experiment_mode}")

    phase_started = time.perf_counter()
    gpt_client = GPTClient(GPTConfig(**cfg.gpt_args))
    context_domain = Domain(os.path.join(cfg.data_path, 'domains'), cfg.context_domain_name)
    if cfg.target_domain_name in ('canonical', 'canonical_countable'):
        target_data_root = os.path.join(cfg.data_path, 'connectR_Project')
    else:
        target_data_root = os.path.join(cfg.data_path, cfg.target_data_dir)
    target_domain = Domain(target_data_root, cfg.target_domain_name)
    pddl_env = PDDLEnv(**cfg.env_args)
    planning_strategy = PlanningStrategy(**cfg.planning_strategy_args)
    first_task_index = 0

    # Generate problem translation candidates without any ground truth
    target_problem_list = [target_domain.get_task_pddl(i) for i in range(cfg.max_tasks)]
    cfg.exp_flags.run_exp_dir = run_exp_dir
    timings['initialization_seconds'] = time.perf_counter() - phase_started
    if cfg.problem_translation_args.active:
        phase_started = time.perf_counter()
        problem_translation_candidates = generate_exact_n_problem_translation_candidates(
            n_candidates=cfg.problem_translation_args.n_candidates,
            gpt_client=gpt_client,
            context_domain=context_domain,
            target_domain=target_domain,
            task_index=first_task_index,
            logprob_selection=cfg.problem_translation_args.logprob_selection,
            logprob_candidates=cfg.problem_translation_args.logprob_candidates,
            add_domain_proposal=cfg.problem_translation_args.add_domain_proposal,
            one_domain_per_candidate=cfg.problem_translation_args.one_domain_per_candidate,
            exp_flags=cfg.exp_flags
        )
        timings['problem_translation_candidate_generation_seconds'] = time.perf_counter() - phase_started
        logging.info(f"Generated {len(problem_translation_candidates)} problem translation candidates.")
        phase_started = time.perf_counter()
        all_ratings, (
            best_rating, best_generated_pddl, best_generated_problem_pddl
        ), aux = evaluate_planning_on_problem_candidates(
            problem_translation_candidates=problem_translation_candidates,
            context_domain=context_domain,
            target_domain=target_domain,
            gpt_client=gpt_client,
            pddl_env=pddl_env,
            planning_strategy=planning_strategy,
            task_index=first_task_index,
            exp_flags=cfg.exp_flags,
            time_limit_seconds=cfg.search_args.time_limit_seconds,
            search_procedure=cfg.search_args.search_procedure,
            seed=cfg.seed,
        )
        timings['search_and_candidate_evaluation_seconds'] = time.perf_counter() - phase_started
        phase_started = time.perf_counter()
        other_task_nls = [target_domain.get_task_nl(i) for i in range(1, cfg.max_tasks)]
        other_task_templates = [target_domain.get_task_template(i) for i in range(1, cfg.max_tasks)]
        if best_generated_problem_pddl is None:
            logging.error("No valid problem translation was produced; skipping remaining translations.")
            gen_problem_list = [None] * cfg.max_tasks
        else:
            gen_problem_list = [best_generated_problem_pddl] + translate_problems_given_one_task(
                gpt_client=gpt_client, domain_pddl=best_generated_pddl, domain_nl=target_domain.get_domain_nl(),
                context_problem_pddl=best_generated_problem_pddl,
                context_problem_nl=target_domain.get_task_nl(first_task_index),
                context_problem_template_pddl=target_domain.get_task_template(first_task_index),
                target_problem_nls=other_task_nls,
                target_problem_templates=other_task_templates
            )
        timings['remaining_problem_translations_seconds'] = time.perf_counter() - phase_started
        logging.info(f"All ratings: {all_ratings}")
    # Assume the target problem is given
    else:
        problem_translation_candidates = []
        target_problem_pddl, _, _ = target_domain.get_task(first_task_index)
        phase_started = time.perf_counter()
        best_rating, best_generated_pddl, aux = evaluate_action_level_planning(
            context_domain=context_domain,
            target_domain=target_domain,
            target_gen_problem_pddl=target_problem_pddl,  # Use the target problem as the initial problem
            gpt_client=gpt_client,
            pddl_env=pddl_env,
            planning_strategy=planning_strategy,
            task_index=first_task_index,
            exp_flags=cfg.exp_flags,
            time_limit_seconds=cfg.search_args.time_limit_seconds,
            search_procedure=cfg.search_args.search_procedure,
            seed=cfg.seed,
        )
        timings['search_and_candidate_evaluation_seconds'] = time.perf_counter() - phase_started
        gen_problem_list = copy.deepcopy(target_problem_list)

    logging.info(f"Best generated domain: {best_generated_pddl}")
    phase_started = time.perf_counter()
    scoring_skipped = any(problem is None for problem in gen_problem_list)
    if scoring_skipped:
        logging.error("Skipping final scoring because no valid translated problems were produced.")
        correct_tasks_frac, (correct_tasks_rw_score, rw_t_to_gen_frac, rw_gen_to_t_frac) = 0.0, (0.0, 0.0, 0.0)
    else:
        correct_tasks_frac, (correct_tasks_rw_score, rw_t_to_gen_frac, rw_gen_to_t_frac) = evaluate_all_tasks(
            pddl_env=pddl_env,
            target_domain_pddl=target_domain.get_domain_pddl(),
            target_domain_problem_pddls=target_problem_list,
            target_gen_domain_pddl=best_generated_pddl,
            target_gen_problem_pddls=gen_problem_list,
            exp_flags=cfg.exp_flags,
        )
    timings['final_scoring_seconds'] = time.perf_counter() - phase_started

    # Save and log the results
    summary_metrics = {
        'correct_tasks_score': correct_tasks_frac,
        'rw_score': correct_tasks_rw_score,
        'rw_t_to_gen_frac': rw_t_to_gen_frac,
        'rw_gen_to_t_frac': rw_gen_to_t_frac,
        'used_prompt_tokens': gpt_client.used_prompt_tokens,
        'used_completion_tokens': gpt_client.used_completion_tokens,
        'cost_dollars': gpt_client.get_cost(),
    }
    # wandb_run.summary.update(summary_metrics)
    phase_started = time.perf_counter()
    gpt_client.save_chats(save_dir=os.path.join(run_exp_dir, "chats"))
    timings['chat_persistence_seconds'] = time.perf_counter() - phase_started
    timings['run_total_seconds'] = time.perf_counter() - run_started_at
    logging.info("[timing] timings=%s", timings)
    file_logger = get_file_logger(os.path.join(run_exp_dir, f"run.log"))
    # Save aux as file
    summary_log_dict = {
        'aux': aux,
        'cfg': cfg.to_dict(),
        'summary_metrics': summary_metrics,
        'timings': timings,
        'llm_timing': gpt_client.timing_summary(),
        'final_scoring_skipped': scoring_skipped,
        'gen_problem_list': gen_problem_list,
        'task_0_problem_translation_candidates': problem_translation_candidates,
        'best_gen_domain_pddl': best_generated_pddl,

    }
    with open(summary_log_path, 'w') as f:
        json.dump(summary_log_dict, f, indent=2)
    # wandb_run.save(summary_log_path)
    file_logger.info(f"Used tokens: {gpt_client.used_tokens}")


def main(_):
    cfg = _CONFIG.value
    run(cfg)


def get_file_logger(log_path):
    logger = logging.getLogger()
    logger.setLevel(logging.INFO)
    target_path = os.path.abspath(log_path)
    for handler in logger.handlers:
        if isinstance(handler, logging.FileHandler) and getattr(handler, 'baseFilename', None) == target_path:
            return logger
    fh = logging.FileHandler(log_path, mode='a')
    fh.setLevel(logging.INFO)
    fh.setFormatter(logging.Formatter("%(asctime)s - %(name)s - %(levelname)s - %(message)s"))
    logger.addHandler(fh)
    return logger 


def _seed_all(seed):
    """Sets the random seed"""
    np.random.seed(seed)
    random.seed(seed)


# def _config_wandb(cfg):
#     log_prefix = cfg.log_prefix
#     debug = cfg.debug
#     wandb_run = wandb.init(
#         **cfg.wandb_args, mode="disabled" if debug else None,
#         config=cfg.to_dict(), name=f"{log_prefix}/{cfg.run_id}"
#     );
#     wandb.config.update(cfg.to_dict())
#     wandb.run.save()
#     return wandb_run


if __name__ == '__main__':
    app.run(main)
