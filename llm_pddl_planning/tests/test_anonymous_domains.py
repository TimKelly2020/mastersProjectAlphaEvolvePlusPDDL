import json
import os
import unittest

from continual_execution import execute_plan_trace
from domains import PDDLEnv
from generate_anonymous_domains import build, build_assembly
from transition_learning import collect_walks, problem_from_state, score_transitions


class AnonymousDomainsTests(unittest.TestCase):
    def test_seeded_generation_hides_names_and_is_deterministic(self):
        first = build(42, 3)
        self.assertEqual(first, build(42, 3))
        self.assertNotEqual(first["domain.pddl"], build(43, 3)["domain.pddl"])
        for word in ("travel", "parcel", "facility", "secured"):
            self.assertNotIn(word, first["domain.pddl"])
            self.assertNotIn(word, first["p01.pddl"])
        self.assertEqual(len(json.loads(first["goals.json"])), 3)
        assembly = build_assembly(42, 3)
        self.assertEqual(assembly, build_assembly(42, 3))
        for word in ("workshop", "component", "assemble", "powered"):
            self.assertNotIn(word, assembly["domain.pddl"])

    def test_heldout_walks_score_true_models(self):
        for files in (build(4101, 2), build_assembly(4201, 2)):
            for name in json.loads(files["heldout_problems.json"]):
                with self.subTest(problem=name, domain=files["domain.pddl"][:60]):
                    problem = files[name]
                    transitions = collect_walks(files["domain.pddl"], problem, [], 1, 2, 42)
                    self.assertTrue(transitions)
                    score = score_transitions(files["domain.pddl"], problem, transitions)
                    self.assertEqual(score["score"], 1.0)
                    self.assertEqual(score["applicability"], 1.0)

    def test_goals_are_sequentially_solvable_from_true_state(self):
        root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
        env = PDDLEnv(os.path.join(root, "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"),
                      "", 20)
        examples = [("facility", 2, "standard"), ("facility", 3, "tool"),
                    ("assembly", 2, "standard"), ("assembly", 3, "standard")]
        for family, stages, variant in examples:
            with self.subTest(family=family, stages=stages, variant=variant):
                files = (build_assembly(42, stages) if family == "assembly"
                         else build(42, stages, variant))
                domain, problem = files["domain.pddl"], files["p01.pddl"]
                goals = json.loads(files["goals.json"])
                for index, goal in enumerate(goals):
                    if index:
                        problem = problem.replace(f"(:goal {goals[index - 1]})", f"(:goal {goal})")
                    plan, valid, message = env.search_plan(domain, problem)
                    self.assertTrue(valid, message)
                    self.assertIsNotNone(plan, message)
                    trace = execute_plan_trace(domain, domain, problem, plan, stop_on_deviation=True)
                    self.assertTrue(trace["goal_reached"])
                    if trace["steps"]:
                        problem = problem_from_state(problem, trace["steps"][-1]["observed"]["post_state"])
                    for completed_goal in goals[:index + 1]:
                        self.assertIn(completed_goal, problem.split("(:goal")[0])


if __name__ == "__main__":
    unittest.main()
