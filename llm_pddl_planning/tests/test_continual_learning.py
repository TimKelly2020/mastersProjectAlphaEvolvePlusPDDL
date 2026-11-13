import asyncio
import json
import copy
import logging
import os
import sys
import tempfile
import unittest
from unittest.mock import AsyncMock, patch

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "src"))
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "..", "openevolve"))

from continual_learning import (
    MAX_PROMPT_BYTES, SYSTEM_MESSAGE, _build_prompt, build_template,
    evaluate_final_random_walks, run_task,
)
from domains import PDDLEnv
from evaluation import PlanRatings, PlanningEvaluator
import main as experiment_main


TRUE = """(define (domain tiny)
  (:requirements :strips)
  (:predicates (ready) (done))
  (:action finish :parameters () :precondition (ready) :effect (done)))"""
TEMPLATE = """(define (domain tiny)
  (:requirements :strips)
  (:predicates)
  (:action finish :parameters () :precondition () :effect ()))"""
PROBLEM = """; this description must not be sent to the model
(define (problem p) (:domain tiny)
  (:init (ready)) (:goal (done)))"""

STEP = {
    "index": 0, "action": "finish",
    "observed_applicable": False,
    "expected": {"applicable": True, "missing_action": False, "pre_state": [], "post_state": []},
    "observed": {"applicable": False, "missing_action": False, "pre_state": [], "post_state": []},
    "state_differences": {
        "pre_state": {"expected_only": [], "observed_only": []},
        "post_state": {"expected_only": [], "observed_only": []},
    },
}


class Client:
    def __init__(self, responses):
        self.responses = iter(responses)
        self.prompts = []

    def make_new_chat(self, system_message):
        return "chat", None

    def complete_one_chat(self, conversation, prompt, temp):
        self.prompts.append(prompt)
        return "chat", next(self.responses), {}

    def save_chats(self, save_dir):
        os.makedirs(save_dir, exist_ok=True)

    def timing_summary(self):
        return {"request_count": len(self.prompts)}


class Env:
    def search_plan(self, domain, problem):
        return "(finish)", True, "Solution found."


class WalkEnv(Env):
    def get_random_walk_plan(self, domain, problem, predicate_descriptor_py, max_steps):
        return ["finish"], ["initial", "final"]

    def get_plan_execution_feedback(self, domain, problem, plan, state_descs, predicate_descriptor_py):
        return True, "executable"


class ContinualLearningTests(unittest.TestCase):
    def test_compact_prompt_keeps_differences_and_omits_oldest_at_budget(self):
        fact = {"predicate": "p", "arguments": ["a"], "negated": False}
        step = copy.deepcopy(STEP)
        step["state_differences"] = {
            "pre_state": {"expected_only": [], "observed_only": []},
            "post_state": {"expected_only": [fact], "observed_only": []},
        }
        traces = [{"candidate_id": str(i), "goal_reached": False, "steps": [step]}
                  for i in range(3)]
        prompt, all_metadata = _build_prompt("template", "problem", "parent", "", traces)
        budget = all_metadata["prompt_bytes_including_system"] - 50
        prompt, metadata = _build_prompt("template", "problem", "parent", "", traces, budget)
        self.assertLessEqual(len(SYSTEM_MESSAGE.encode()) + len(prompt.encode()), budget)
        self.assertGreater(metadata["omitted_oldest_traces"], 0)
        self.assertEqual(metadata["included_trace_ids"][-1], "2")
        self.assertIn('"omitted_oldest_traces":', prompt)
        self.assertIn('"expected_only":[{"predicate":"p"', prompt)
        self.assertNotIn('"pre_state":[]', prompt)
        self.assertEqual(len(traces), 3)

    def test_compact_prompt_errors_and_oversized_fixed_or_recent_content(self):
        trace = {"candidate_id": "bad", "error": "parse error"}
        prompt, metadata = _build_prompt("t", "p", "c", "", [trace])
        self.assertIn('"error":"parse error"', prompt)
        self.assertEqual(metadata["included_trace_ids"], ["bad"])
        with self.assertRaisesRegex(ValueError, "Fixed continual prompt"):
            _build_prompt("x" * 1000, "p", "c", "", [], 500)
        with self.assertRaisesRegex(ValueError, "Most recent compact trace"):
            _build_prompt("t", "p", "c", "", [
                {"candidate_id": "bad", "error": "x" * 1000}
            ], 900)

    def test_random_walk_problem_is_case_normalized(self):
        result = {"candidates": [{"id": "candidate", "status": "executed"}],
                  "best_candidate_id": "candidate", "best_domain_pddl": TRUE}
        with tempfile.TemporaryDirectory() as directory, patch(
            "continual_learning.PlanningEvaluator"
        ) as evaluator:
            evaluator.return_value.evaluate_generated_domain_with_random_walks = AsyncMock(
                return_value=(0.5, 0.5, 0.5)
            )
            evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM.upper(), env=Env(),
                exp_flags={}, output_path=os.path.join(directory, "task.json"),
            )
            kwargs = evaluator.call_args.kwargs
            self.assertEqual(kwargs["target_problem_pddl"], kwargs["target_gen_problem_pddl"])
            self.assertEqual(kwargs["target_problem_pddl"], "\n" + PROBLEM.split("\n", 1)[1])

    def test_interrupted_search_resumes_after_last_completed_candidate(self):
        template = build_template(TRUE, TEMPLATE)
        for search in ("greedy", "evolve"):
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory:
                path = os.path.join(directory, "task.json")
                client = Client([TRUE])
                original_complete = client.complete_one_chat

                def interrupt_second(conversation, prompt, temp):
                    if client.prompts:
                        raise KeyboardInterrupt()
                    return original_complete(conversation, prompt, temp)

                client.complete_one_chat = interrupt_second
                args = dict(
                    true_domain=TRUE, template=template, problem=PROBLEM, env=Env(),
                    search=search, turns=2, best_of_n=1, time_limit_seconds=120,
                    output_path=path, seed=42,
                )
                with patch("continual_learning.execute_plan_trace", return_value={
                    "steps": [STEP], "goal_reached": False,
                }):
                    with self.assertRaises(KeyboardInterrupt):
                        run_task(client=client, **args)
                with open(path, encoding="utf-8") as file:
                    before = json.load(file)
                self.assertEqual(len(before["candidates"]), 1)
                self.assertEqual(before["status"], "in_progress")
                resumed_client = Client([TRUE])
                with patch("continual_learning.execute_plan_trace", return_value={
                    "steps": [{"observed_applicable": True}], "goal_reached": True,
                }):
                    result = run_task(client=resumed_client, resume=True, **args)
                self.assertEqual(result["status"], "goal_reached")
                self.assertEqual(len(result["candidates"]), 2)
                self.assertEqual(result["candidates"][0]["id"], before["candidates"][0]["id"])
                self.assertEqual(result["candidates"][1]["iteration"], 2)
                self.assertIn('"observed_applicable":false', resumed_client.prompts[0])
                self.assertIn('"state_differences":', resumed_client.prompts[0])
                self.assertEqual(result["candidates"][1]["prompt_metadata"]["format"], "compact-traces-v1")
                self.assertLessEqual(result["candidates"][1]["prompt_metadata"]["prompt_bytes_including_system"],
                                     MAX_PROMPT_BYTES)
                self.assertGreaterEqual(result["elapsed_seconds"], before["elapsed_seconds"])
                self.assertEqual(len(resumed_client.prompts), 1)

    def test_legacy_checkpoint_rebuilds_evolve_population(self):
        template = build_template(TRUE, TEMPLATE)
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            args = dict(
                true_domain=TRUE, template=template, problem=PROBLEM, env=Env(),
                search="evolve", turns=2, best_of_n=1, time_limit_seconds=120,
                output_path=path, seed=42,
            )
            client = Client([TRUE])
            original_complete = client.complete_one_chat

            def interrupt_second(conversation, prompt, temp):
                if client.prompts:
                    raise KeyboardInterrupt()
                return original_complete(conversation, prompt, temp)

            client.complete_one_chat = interrupt_second
            with patch("continual_learning.execute_plan_trace", return_value={
                "steps": [STEP], "goal_reached": False,
            }), self.assertRaises(KeyboardInterrupt):
                run_task(client=client, **args)
            with open(path, encoding="utf-8") as file:
                legacy = json.load(file)
            for key in ("checkpoint", "identity", "elapsed_seconds", "best_candidate_id", "best_domain_pddl"):
                legacy.pop(key)
            with open(path, "w", encoding="utf-8") as file:
                json.dump(legacy, file)
            with patch("continual_learning.execute_plan_trace", return_value={
                "steps": [{"observed_applicable": True}], "goal_reached": True,
            }):
                result = run_task(client=Client([TRUE]), resume=True, **args)
            self.assertEqual(result["status"], "goal_reached")
            self.assertEqual(len(result["candidates"]), 2)
            self.assertEqual(legacy["candidates"][0]["id"], result["checkpoint"]["database"]["programs"][1]["id"])

    def test_resume_rejects_changed_task(self):
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            args = dict(
                true_domain=TRUE, template=build_template(TRUE, TEMPLATE), problem=PROBLEM,
                env=Env(), search="greedy", turns=1, best_of_n=1,
                time_limit_seconds=120, output_path=path, seed=42,
            )
            with self.assertRaises(StopIteration):
                run_task(client=Client([]), **args)
            args["problem"] = PROBLEM.replace("(:init (ready))", "(:init)")
            with self.assertRaisesRegex(ValueError, "does not match"):
                run_task(client=Client([TRUE]), resume=True, **args)

    def test_template_includes_reference_predicates_but_not_action_logic(self):
        template = build_template(TRUE, TEMPLATE)
        self.assertIn("(ready)", template)
        self.assertIn("(done)", template)
        self.assertNotIn(":precondition (ready)", template)
        self.assertNotIn(":effect (done)", template)

    def test_both_searches_use_trace_feedback_and_stop_on_goal(self):
        template = build_template(TRUE, TEMPLATE)
        for search in ("greedy", "evolve"):
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory:
                client = Client([TRUE, TRUE])
                observed = [
                    {"steps": [STEP], "goal_reached": False},
                    {"steps": [{"observed_applicable": True}], "goal_reached": True},
                ]
                path = os.path.join(directory, "task.json")
                with patch("continual_learning.execute_plan_trace", side_effect=observed):
                    result = run_task(
                        true_domain=TRUE, template=template, problem=PROBLEM,
                        client=client, env=Env(), search=search, turns=5,
                        best_of_n=1, time_limit_seconds=120, output_path=path, seed=42,
                    )
                self.assertEqual(result["status"], "goal_reached", result)
                self.assertEqual(len(result["candidates"]), 2)
                self.assertIn('"observed_applicable":false', client.prompts[1])
                self.assertNotIn(TRUE, client.prompts[0])
                self.assertNotIn("this description", client.prompts[0])
                with open(path, encoding="utf-8") as file:
                    self.assertTrue(json.load(file)["goal_reached"])

    def test_invalid_vocabulary_is_reported_without_execution(self):
        template = build_template(TRUE, TEMPLATE)
        invalid = TRUE.replace("(done)", "(invented)")
        client = Client([invalid])
        with tempfile.TemporaryDirectory() as directory, patch(
            "continual_learning.execute_plan_trace"
        ) as executor:
            result = run_task(
                true_domain=TRUE, template=template, problem=PROBLEM,
                client=client, env=Env(), search="greedy", turns=1,
                best_of_n=1, time_limit_seconds=120,
                output_path=os.path.join(directory, "task.json"), seed=42,
            )
        self.assertEqual(result["status"], "iteration_limit")
        self.assertEqual(result["candidates"][0]["status"], "invalid_domain")
        executor.assert_not_called()

    def test_final_random_walk_assessment_uses_selected_domain_and_persists(self):
        template = build_template(TRUE, TEMPLATE)
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            with patch("continual_learning.execute_plan_trace", return_value={
                "steps": [{"observed_applicable": True}], "goal_reached": True,
            }):
                result = run_task(
                    true_domain=TRUE, template=template, problem=PROBLEM,
                    client=Client([TRUE]), env=Env(), search="greedy", turns=1,
                    best_of_n=1, time_limit_seconds=120, output_path=path, seed=42,
                )
            from ml_collections import ConfigDict
            assessment = evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM,
                env=WalkEnv(), exp_flags=ConfigDict(), output_path=path,
            )
            self.assertEqual(assessment["status"], "completed")
            self.assertEqual(assessment["rw_score"], 1.0)
            self.assertEqual(assessment["rw_t_to_gen_frac"], 1.0)
            self.assertEqual(assessment["rw_gen_to_t_frac"], 1.0)
            with open(path, encoding="utf-8") as file:
                self.assertEqual(json.load(file)["random_walk_evaluation"], assessment)

    def test_no_generated_candidate_is_not_reported_as_a_zero_score(self):
        from ml_collections import ConfigDict
        result = {"candidates": [], "best_candidate_id": "template"}
        with tempfile.TemporaryDirectory() as directory:
            assessment = evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM,
                env=Env(), exp_flags=ConfigDict(),
                output_path=os.path.join(directory, "task.json"),
            )
        self.assertEqual(assessment["status"], "skipped")
        self.assertNotIn("rw_score", assessment)

    def test_random_walk_failure_is_not_reported_as_a_score(self):
        from ml_collections import ConfigDict
        result = {"candidates": [{"id": "candidate", "status": "executed"}],
                  "best_candidate_id": "candidate", "best_domain_pddl": TRUE}
        with tempfile.TemporaryDirectory() as directory, patch(
            "evaluation.PlanningEvaluator.evaluate_generated_domain_with_random_walks",
            new_callable=AsyncMock, side_effect=RuntimeError("walk failed"),
        ):
            path = os.path.join(directory, "task.json")
            assessment = evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM,
                env=Env(), exp_flags=ConfigDict(), output_path=path,
            )
            self.assertEqual(assessment["status"], "failed")
            self.assertIn("walk failed", assessment["error"])
            self.assertNotIn("rw_score", assessment)
            with open(path, encoding="utf-8") as file:
                self.assertEqual(json.load(file)["random_walk_evaluation"], assessment)

    def test_partial_random_walk_batch_failure_does_not_return_partial_score(self):
        from ml_collections import ConfigDict
        result = {"candidates": [{"id": "candidate", "status": "executed"}],
                  "best_candidate_id": "candidate", "best_domain_pddl": TRUE}

        async def walk(domain, index):
            if index >= 5:
                raise RuntimeError("batch failed")
            return ("t_to_gen" if index % 2 == 0 else "gen_to_t", True, False)

        with tempfile.TemporaryDirectory() as directory, patch(
            "evaluation.PlanningEvaluator._evaluate_single_random_walk_async",
            side_effect=walk,
        ):
            assessment = evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM,
                env=WalkEnv(), exp_flags=ConfigDict(),
                output_path=os.path.join(directory, "task.json"),
            )
        self.assertEqual(assessment["status"], "failed")
        self.assertIn("batch failed", assessment["error"])
        self.assertNotIn("rw_score", assessment)

    def test_empty_generated_walk_fails_strictly_but_preserves_default_rating(self):
        from ml_collections import ConfigDict
        evaluator = PlanningEvaluator(
            env=WalkEnv(), target_domain_pddl=TRUE, target_problem_pddl=PROBLEM,
            target_gen_problem_pddl=PROBLEM, rw_feedback=True,
            predicate_descriptor_py="", exp_flags=ConfigDict(), bi_rw_feedback=True,
        )

        async def walk(domain, index):
            if index == 1:
                return "empty_plan", None, True
            return ("t_to_gen" if index % 2 == 0 else "gen_to_t", True, False)

        with patch.object(evaluator, "_evaluate_single_random_walk_async", side_effect=walk):
            with self.assertRaisesRegex(ValueError, "empty generated-domain walk"):
                asyncio.run(evaluator.evaluate_generated_domain_with_random_walks(
                    TRUE, require_complete=True
                ))
            self.assertEqual(
                asyncio.run(evaluator.evaluate_generated_domain_with_random_walks(TRUE)),
                (PlanRatings.NO_PLAN, 0, 0),
            )

    def test_evaluator_construction_failure_is_recorded(self):
        from ml_collections import ConfigDict
        result = {"candidates": [{"id": "candidate", "status": "executed"}],
                  "best_candidate_id": "candidate", "best_domain_pddl": TRUE}
        with tempfile.TemporaryDirectory() as directory, patch(
            "continual_learning.PlanningEvaluator", side_effect=RuntimeError("setup failed")
        ):
            path = os.path.join(directory, "task.json")
            assessment = evaluate_final_random_walks(
                result=result, true_domain=TRUE, problem=PROBLEM,
                env=Env(), exp_flags=ConfigDict(), output_path=path,
            )
            self.assertEqual(assessment["status"], "failed")
            self.assertIn("setup failed", assessment["error"])
            self.assertNotIn("rw_score", assessment)
            with open(path, encoding="utf-8") as file:
                self.assertEqual(json.load(file)["random_walk_evaluation"], assessment)

    def test_planner_failure_is_recorded_and_sent_to_next_attempt(self):
        template = build_template(TRUE, TEMPLATE)
        client = Client([TRUE, TRUE])
        env = Env()
        env.search_plan = lambda domain, problem: (None, True, "No plan found")
        with tempfile.TemporaryDirectory() as directory:
            result = run_task(
                true_domain=TRUE, template=template, problem=PROBLEM,
                client=client, env=env, search="greedy", turns=2,
                best_of_n=1, time_limit_seconds=120,
                output_path=os.path.join(directory, "task.json"), seed=42,
            )
        self.assertEqual(result["status"], "iteration_limit")
        self.assertIn("No plan found", client.prompts[1])
        self.assertEqual([c["status"] for c in result["candidates"]], ["no_plan", "no_plan"])

    def test_provider_failure_is_persisted_and_propagated(self):
        template = build_template(TRUE, TEMPLATE)
        client = Client([])
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, "task.json")
            with self.assertRaises(StopIteration):
                run_task(
                    true_domain=TRUE, template=template, problem=PROBLEM,
                    client=client, env=Env(), search="greedy", turns=1,
                    best_of_n=1, time_limit_seconds=120, output_path=path, seed=42,
                )
            with open(path, encoding="utf-8") as file:
                self.assertEqual(json.load(file)["status"], "provider_error")

    def test_real_planner_and_executor_reach_goal(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        planner = os.path.join(
            root, "llm_pddl_planning", "src", "downward-release-22.06.1",
            "fast-downward.py",
        )
        binary = os.path.join(os.path.dirname(planner), "builds", "release", "bin", "downward")
        if not os.path.isfile(binary):
            self.skipTest("Fast Downward release build is unavailable")
        env = PDDLEnv(fd_py_path=planner, val_bin_path="unused", fd_search_time_limit=30)
        with tempfile.TemporaryDirectory() as directory:
            result = run_task(
                true_domain=TRUE, template=build_template(TRUE, TEMPLATE), problem=PROBLEM,
                client=Client([TRUE]), env=env, search="greedy", turns=1,
                best_of_n=1, time_limit_seconds=120,
                output_path=os.path.join(directory, "task.json"), seed=42,
            )
        self.assertEqual(result["status"], "goal_reached", result)
        self.assertEqual(result["traces"][0]["steps"][0]["action"], "finish")
        self.assertTrue(result["traces"][0]["goal_reached"])
        self.assertIn(
            {"predicate": "ready", "arguments": [], "negated": False},
            result["traces"][0]["steps"][0]["observed"]["pre_state"],
        )

    def test_real_plan_failure_becomes_feedback_for_next_candidate(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        planner = os.path.join(
            root, "llm_pddl_planning", "src", "downward-release-22.06.1",
            "fast-downward.py",
        )
        if not os.path.isfile(os.path.join(os.path.dirname(planner), "builds", "release", "bin", "downward")):
            self.skipTest("Fast Downward release build is unavailable")
        true_domain = """(define (domain learn)
          (:requirements :strips)
          (:predicates (ready) (done))
          (:action prepare :parameters () :precondition (and) :effect (ready))
          (:action finish :parameters () :precondition (ready) :effect (done)))"""
        template = """(define (domain learn)
          (:requirements :strips)
          (:predicates)
          (:action prepare :parameters () :precondition () :effect ())
          (:action finish :parameters () :precondition () :effect ()))"""
        problem = "(define (problem p) (:domain learn) (:init) (:goal (done)))"
        wrong = true_domain.replace(":precondition (ready) :effect (done)", ":precondition (and) :effect (done)")
        env = PDDLEnv(fd_py_path=planner, val_bin_path="unused", fd_search_time_limit=30)
        for search in ("greedy", "evolve"):
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory:
                client = Client([wrong, true_domain])
                result = run_task(
                    true_domain=true_domain, template=build_template(true_domain, template),
                    problem=problem, client=client, env=env, search=search, turns=2,
                    best_of_n=1, time_limit_seconds=120,
                    output_path=os.path.join(directory, "task.json"), seed=42,
                )
                self.assertEqual(result["status"], "goal_reached", result)
                self.assertFalse(result["traces"][0]["steps"][0]["observed_applicable"])
                self.assertIn('"observed_applicable":false', client.prompts[1])
                self.assertTrue(result["traces"][1]["goal_reached"])

    def test_main_continual_mode_runs_without_natural_language_files(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        planner = os.path.join(
            root, "llm_pddl_planning", "src", "downward-release-22.06.1",
            "fast-downward.py",
        )
        if not os.path.isfile(os.path.join(os.path.dirname(planner), "builds", "release", "bin", "downward")):
            self.skipTest("Fast Downward release build is unavailable")
        for search in ("greedy", "evolve"):
            with self.subTest(search=search), tempfile.TemporaryDirectory() as directory:
                domain_dir = os.path.join(directory, "data", "ood_domains", "tiny")
                os.makedirs(domain_dir)
                for name, contents in (
                    ("domain.pddl", TRUE), ("domain_template.pddl", TEMPLATE),
                    ("p01.pddl", PROBLEM),
                ):
                    with open(os.path.join(domain_dir, name), "w", encoding="utf-8") as file:
                        file.write(contents)
                cfg = copy.deepcopy(experiment_main._CONFIG.default)
                cfg.data_path = os.path.join(directory, "data")
                cfg.exp_path = os.path.join(directory, "results")
                cfg.log_prefix = search
                cfg.experiment_mode = "continual"
                cfg.target_domain_name = "tiny"
                cfg.max_tasks = 1
                cfg.search_args.search_procedure = search
                cfg.search_args.time_limit_seconds = 120
                cfg.planning_strategy_args.turns = 2
                cfg.env_args.fd_py_path = planner
                cfg.env_args.fd_search_time_limit = 30
                client = Client([TRUE])
                root_logger = logging.getLogger()
                saved_handlers = root_logger.handlers[:]
                try:
                    with patch.object(experiment_main, "GPTClient", return_value=client), patch(
                        "evaluation.PlanningEvaluator.evaluate_generated_domain_with_random_walks",
                        new_callable=AsyncMock, return_value=(0.8, 1.0, 0.67),
                    ) as random_walks:
                        experiment_main.run(cfg)
                finally:
                    for handler in root_logger.handlers[:]:
                        root_logger.removeHandler(handler)
                        handler.close()
                    root_logger.handlers.extend(saved_handlers)
                path = os.path.join(directory, "results", search, "seed_42", "continual_summary.json")
                with open(path, encoding="utf-8") as file:
                    summary = json.load(file)
                self.assertEqual(summary["search"], search)
                self.assertEqual(summary["tasks"][0]["status"], "goal_reached")
                assessment = summary["tasks"][0]["random_walk_evaluation"]
                self.assertEqual(assessment["rw_score"], 0.8)
                self.assertEqual(assessment["rw_t_to_gen_frac"], 1.0)
                self.assertEqual(assessment["rw_gen_to_t_frac"], 0.67)
                random_walks.assert_awaited_once_with(TRUE, require_complete=True)
                self.assertNotIn("this description", client.prompts[0])
                cfg.resume_continual = True
                saved_handlers = root_logger.handlers[:]
                try:
                    with patch.object(experiment_main, "GPTClient") as unused_client:
                        experiment_main.run(cfg)
                    unused_client.assert_not_called()
                finally:
                    for handler in root_logger.handlers[:]:
                        root_logger.removeHandler(handler)
                        handler.close()
                    root_logger.handlers.extend(saved_handlers)
                with open(path, encoding="utf-8") as file:
                    self.assertEqual(json.load(file), summary)


if __name__ == "__main__":
    unittest.main()
