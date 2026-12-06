"""Tests for the greedy-vs-evolve comparison fixes.

Run from the repo root:
    PYTHONPATH="llm_pddl_planning/src:openevolve:." \
        python -m unittest llm_pddl_planning/tests/test_search_comparison_fixes.py
"""

import asyncio
import json
import os
import sys
import tempfile
import unittest
from types import SimpleNamespace
from unittest import mock

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "..", "src")
if SRC not in sys.path:
    sys.path.insert(0, SRC)

import planning  # noqa: E402
from evaluation import PlanRatings  # noqa: E402


class FakeChatClient:
    """Mimics GPTClient's branching: completions land in copied conversations."""

    def __init__(self):
        self.conv_cache = {}
        self.temperatures = []
        self.continued_from = []
        self._n = 0

    def _new_id(self):
        self._n += 1
        return f"conv{self._n}"

    def make_new_chat(self, system_message):
        conv_id = self._new_id()
        self.conv_cache[conv_id] = [{"role": "system", "content": system_message}]
        return conv_id, None

    def complete_n_chats(self, conv_id, user_input, n_completions, temp):
        self.continued_from.append(conv_id)
        self.temperatures.append(temp)
        self.conv_cache[conv_id].append({"role": "user", "content": user_input})
        ids = []
        for i in range(n_completions):
            new_id = self._new_id()
            self.conv_cache[new_id] = list(self.conv_cache[conv_id]) + [
                {"role": "assistant", "content": f"answer {new_id}"}]
            ids.append(new_id)
        return ids, [f"answer {i}" for i in ids], {}

    def complete_one_chat(self, conv_id, user_input, temp=0.0):
        ids, outputs, aux = self.complete_n_chats(conv_id, user_input, 1, temp)
        return ids[0], outputs[0], aux


class FakeEvaluator:
    """Returns ratings from a script; optionally hangs on a given call."""

    def __init__(self, ratings, hang_on=None):
        self.ratings = list(ratings)
        self.calls = 0
        self.hang_on = hang_on

    async def rate_domain_modification(self, pddl_obj, gpt_output):
        self.calls += 1
        if self.hang_on is not None and self.calls >= self.hang_on:
            await asyncio.sleep(3600)
        rating = self.ratings.pop(0)
        return SimpleNamespace(rating=rating, error_msg="err",
                               new_pddl_obj=SimpleNamespace(to_str=lambda r=rating: f"domain {r}"))


def read_log(path):
    with open(path, encoding="utf-8") as f:
        return [json.loads(line) for line in f if line.strip()]


class GreedySearchTests(unittest.TestCase):
    def run_greedy(self, ratings, turns, best_of_n, time_limit=None, hang_on=None):
        client = FakeChatClient()
        conv_id, _ = client.make_new_chat("sys")
        evaluator = FakeEvaluator(ratings, hang_on=hang_on)
        log = os.path.join(tempfile.mkdtemp(), "candidates.jsonl")
        result = planning.greedy_search(
            turns, time_limit, 0.0, conv_id, "init", client, evaluator,
            SimpleNamespace(to_str=lambda: "template"),
            planning.PlanningStrategy(turns=turns, best_of_n=best_of_n),
            float("-inf"), "template", candidate_log=log, problem_candidate=1,
        )
        return result, client, log

    def test_logs_every_completion_and_counts_candidates(self):
        (best, pddl, _, summary), _, log = self.run_greedy(
            [0.1, 0.5, 0.3, 0.2, 0.4, 0.6], turns=2, best_of_n=3)
        rows = read_log(log)
        self.assertEqual([r["rating"] for r in rows], [0.1, 0.5, 0.3, 0.2, 0.4, 0.6])
        self.assertEqual([(r["turn"], r["sample"]) for r in rows],
                         [(1, 1), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3)])
        self.assertEqual(summary["candidates_evaluated"], 6)
        self.assertEqual(summary["best_candidate_index"], 6)
        self.assertEqual(best, 0.6)

    def test_single_sample_continues_from_answered_conversation(self):
        _, client, _ = self.run_greedy([0.1, 0.2, 0.3], turns=3, best_of_n=1)
        # Each later turn must continue from the conversation holding the
        # previous assistant reply, not from the reply-less parent.
        for conv_id in client.continued_from[1:]:
            self.assertEqual(client.conv_cache[conv_id][-2]["role"], "assistant")
        self.assertEqual(set(client.temperatures), {planning.STOCHASTIC_TEMPERATURE})

    def test_stops_at_solution(self):
        (best, _, _, summary), _, _ = self.run_greedy(
            [0.2, PlanRatings.SOLUTION_FOUND, 0.1], turns=3, best_of_n=1)
        self.assertEqual(best, PlanRatings.SOLUTION_FOUND)
        self.assertEqual(summary["candidates_evaluated"], 2)
        self.assertEqual(summary["solved_at_candidate"], 2)

    def test_timeout_returns_best_so_far(self):
        (best, pddl, _, summary), _, _ = self.run_greedy(
            [0.4, 0.7, 0.9], turns=3, best_of_n=1, time_limit=1, hang_on=3)
        self.assertEqual(best, 0.7)
        self.assertEqual(pddl, "domain 0.7")
        self.assertEqual(summary["candidates_evaluated"], 2)


class SummaryTests(unittest.TestCase):
    def test_summary_is_per_method_and_problem_candidate(self):
        log = os.path.join(tempfile.mkdtemp(), "candidates.jsonl")
        planning.record_candidate(log, "evolve", 1, 0.3)
        planning.record_candidate(log, "evolve", 2, 0.9)
        planning.record_candidate(log, "evolve", 1, float("-inf"))
        planning.record_candidate(log, "evolve", 1, 0.5)
        summary = planning.summarize_candidates(log, "evolve", 1)
        self.assertEqual(summary["candidates_evaluated"], 3)
        self.assertEqual(summary["best_candidate_index"], 3)
        self.assertFalse(summary["solved"])
        self.assertIsNone(read_log(log)[2]["rating"])


class EvolveConfigTests(unittest.TestCase):
    def test_seed_is_passed_to_openevolve(self):
        import yaml
        repo_root = os.path.abspath(os.path.join(HERE, "..", ".."))
        cwd = os.getcwd()
        os.chdir(repo_root)
        try:
            client = SimpleNamespace(config=SimpleNamespace(model_name="m", base_url=None))
            path = planning.make_evolve_config(5, 3, "init", client, "template", seed=7)
        finally:
            os.chdir(cwd)
        with open(path) as f:
            data = yaml.safe_load(f)
        self.assertEqual(data["random_seed"], 7)
        self.assertEqual(data["max_iterations"], 15)


class MainRoutingTests(unittest.TestCase):
    def test_search_procedure_reaches_search_without_problem_translation(self):
        import main

        class Stop(Exception):
            pass

        captured = {}

        def fake_search(**kwargs):
            captured.update(kwargs)
            raise Stop

        from absl import flags
        cfg = flags.FLAGS["cfg"].default.copy_and_resolve_references()
        cfg.experiment_mode = "standard"
        cfg.problem_translation_args.active = False
        cfg.search_args.search_procedure = "evolve"
        cfg.seed = 11
        cfg.max_tasks = 1
        cfg.target_data_dir = "ood_domains"
        cfg.target_domain_name = "grippers"
        cfg.data_path = os.path.join(HERE, "..", "data")
        cfg.exp_path = tempfile.mkdtemp()
        cfg.log_prefix = "routing"
        cfg.gpt_args.api_key = "dummy"
        cfg.gpt_args.base_url = "http://127.0.0.1:9/v1"

        with mock.patch.object(main, "evaluate_action_level_planning", fake_search), \
                mock.patch.object(main, "PDDLEnv", lambda **kw: None):
            with self.assertRaises(Stop):
                main.run(cfg)
        self.assertEqual(captured["search_procedure"], "evolve")
        self.assertEqual(captured["seed"], 11)


if __name__ == "__main__":
    unittest.main(verbosity=2)
