import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src"))

from ml_collections import ConfigDict
from planning import _evaluate_all_tasks_plan_gen


class _FakeEnv:
    def search_plan(self, domain_pddl, problem_pddl):
        return ["noop"], True, None

    def validate_plan(self, domain_pddl, problem_pddl, plan):
        return True, None


class MissingProblemTranslationTests(unittest.TestCase):
    def test_missing_translation_is_scored_as_invalid_task(self):
        score = _evaluate_all_tasks_plan_gen(
            pddl_env=_FakeEnv(),
            target_domain_pddl="target",
            target_domain_problem_pddls=["target-0", "target-1"],
            target_gen_domain_pddl="generated",
            target_gen_problem_pddls=[None, "generated-1"],
            exp_flags=ConfigDict(),
        )

        self.assertEqual(score, 0.5)


if __name__ == "__main__":
    unittest.main()
