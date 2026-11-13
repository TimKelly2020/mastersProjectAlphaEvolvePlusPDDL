import json
from pathlib import Path
import tempfile
import unittest

import networkx as nx

from continual_execution import _parse_plan, execute_plan_trace
from continual_learning import _signature, build_template, evaluate_final_random_walks
from domains import PDDLEnv
from generate_synthetic_protocol import TOPOLOGIES, build
from pddl.logic.base import Not
from pddl.parser.domain import DomainParser
from pddl_utils import PDDLObj
from sequential_search import replace_goal
from transition_learning import collect_walks, problem_from_state, score_transitions


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "llm_pddl_planning" / "data" / "ood_domains"


class SyntheticProtocolTests(unittest.TestCase):
    def test_prepared_files_are_reproducible(self):
        for index in range(1, 13):
            folder = DATA / f"synthetic_protocol_{index:02}"
            metadata = json.loads((folder / "generation.json").read_text())
            expected = build(metadata["seed"], metadata["topology"])
            with self.subTest(domain=folder.name):
                for name, text in expected.items():
                    self.assertEqual((folder / name).read_text(), text)

    def test_deterministic_structural_generation(self):
        examples = [build(5100 + index, topology) for index, topology in enumerate(TOPOLOGIES)]
        self.assertEqual(examples[0], build(5100, TOPOLOGIES[0]))
        for files in examples:
            metadata = json.loads(files["generation.json"])
            self.assertEqual(metadata["reachable_states"], 16384)
            self.assertGreaterEqual(min(metadata["goal_minimum_steps_from_witness_states"]), 4)
            true_signature = _signature(DomainParser()(files["domain.pddl"]))
            template = files["domain_template.pddl"]
            template_signature = _signature(PDDLObj(template, template).domain_pddl)
            self.assertEqual(true_signature[:1] + true_signature[2:],
                             template_signature[:1] + template_signature[2:])
            self.assertNotEqual(files["p01.pddl"], files["heldout01.pddl"])
            self.assertNotEqual(files["heldout01.pddl"], files["heldout02.pddl"])

    def test_build_template_supplies_true_predicates(self):
        for index in (1, 4, 7, 10):
            folder = DATA / f"synthetic_protocol_{index:02}"
            with self.subTest(domain=folder.name):
                template = build_template((folder / "domain.pddl").read_text(),
                                          (folder / "domain_template.pddl").read_text())
                parsed = DomainParser()(template)
                self.assertEqual(len(parsed.predicates), 31)
                self.assertNotIn("dummy-predicate", template)

    def test_description_explains_vocabulary_without_disclosing_action_definitions(self):
        files = build(5100, TOPOLOGIES[0])
        parsed = DomainParser()(files["domain.pddl"])
        description = files["domain.nl"]
        for predicate in parsed.predicates:
            self.assertIn(predicate.name, description)
        for action in parsed.actions:
            self.assertIn(action.name, description)
        self.assertNotIn(":precondition", description)
        self.assertNotIn(":effect", description)

    def test_operator_graphs_are_not_renamed_copies(self):
        fingerprints = set()
        for index in range(1, 13):
            folder = DATA / f"synthetic_protocol_{index:02}"
            domain = DomainParser()((folder / "domain.pddl").read_text())
            graph = nx.Graph()
            for predicate in domain.predicates:
                graph.add_node(("p", predicate.name), kind="predicate")
            for action in domain.actions:
                node = ("a", action.name)
                graph.add_node(node, kind="action")
                for predicate in getattr(action.precondition, "operands", (action.precondition,)):
                    graph.add_edge(node, ("p", predicate.name), kind="precondition")
                for effect in action.effect.operands:
                    if hasattr(effect, "argument"):
                        graph[node][("p", effect.argument.name)]["kind"] = "precondition-delete"
                    else:
                        graph.add_edge(node, ("p", effect.name), kind="add")
            fingerprints.add(nx.weisfeiler_lehman_graph_hash(
                graph, node_attr="kind", edge_attr="kind", iterations=3))
        self.assertEqual(len(fingerprints), 12)

    def test_operator_shapes_differ_from_selected_benchmark_schemas(self):
        def shapes(folder):
            domain = DomainParser()((DATA / folder / "domain.pddl").read_text())
            result = set()
            for action in domain.actions:
                preconditions = getattr(action.precondition, "operands", (action.precondition,))
                effects = getattr(action.effect, "operands", (action.effect,))
                deletes = sum(isinstance(effect, Not) for effect in effects)
                result.add((len(preconditions), len(effects) - deletes, deletes))
            return result

        references = [shapes(name) for name in (
            "blocks", "grippers", "logistics00", "depot", "driverlog", "miconic",
            "rovers", "satellite", "zenotravel",
        )]
        for index in range(1, 13):
            candidate = shapes(f"synthetic_protocol_{index:02}")
            for reference in references:
                self.assertLessEqual(len(candidate & reference) / len(candidate | reference), 0.25)

    def test_heldout_walks_match_true_models(self):
        for index in (1, 4, 7, 10):
            folder = DATA / f"synthetic_protocol_{index:02}"
            domain = (folder / "domain.pddl").read_text()
            for name in json.loads((folder / "heldout_problems.json").read_text()):
                with self.subTest(domain=folder.name, problem=name):
                    problem = (folder / name).read_text()
                    transitions = collect_walks(domain, problem, [], 1, 2, 42)
                    self.assertTrue(transitions)
                    scoring = score_transitions(domain, problem, transitions)
                    self.assertEqual(scoring["score"], 1.0)
                    self.assertEqual(scoring["applicability"], 1.0)

    def test_training_walks_cover_more_than_the_old_ten_transitions(self):
        folder = DATA / "synthetic_protocol_01"
        domain = (folder / "domain.pddl").read_text()
        problem = (folder / "p01.pddl").read_text()
        transitions = collect_walks(domain, problem, [], 4, 8, 42)
        self.assertEqual(len(transitions), 32)
        self.assertGreater(len({item["action"] for item in transitions}), 10)
        self.assertEqual(score_transitions(domain, problem, transitions[:2])["score"], 1.0)

    def test_final_bidirectional_walks_work_with_propositional_domain(self):
        folder = DATA / "synthetic_protocol_01"
        domain = (folder / "domain.pddl").read_text()
        problem = (folder / "p01.pddl").read_text()
        planner = ROOT / "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"
        env = PDDLEnv(str(planner), "", 30)
        result = {"candidates": [{"id": "true", "status": "evaluated"}],
                  "best_candidate_id": "true", "best_domain_pddl": domain}
        with tempfile.TemporaryDirectory() as directory:
            assessment = evaluate_final_random_walks(
                result=result, true_domain=domain, problem=problem, env=env,
                exp_flags={"random_walk_count": 2, "random_walk_batch_size": 1},
                output_path=str(Path(directory) / "task.json"))
        self.assertEqual(assessment["status"], "completed", assessment)
        self.assertEqual(assessment["rw_score"], 1.0)

    def test_all_generated_domains_solve_ordered_goals_from_true_state(self):
        planner = ROOT / "llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"
        env = PDDLEnv(str(planner), "", 30)
        for index in range(1, 13):
            folder = DATA / f"synthetic_protocol_{index:02}"
            domain = (folder / "domain.pddl").read_text()
            problem = (folder / "p01.pddl").read_text()
            goals = json.loads((folder / "goals.json").read_text())
            with self.subTest(domain=folder.name):
                for goal_index, goal in enumerate(goals):
                    problem = replace_goal(problem, goal)
                    plan, valid, message = env.search_plan(domain, problem)
                    self.assertTrue(valid, message)
                    self.assertIsNotNone(plan, message)
                    self.assertGreaterEqual(len(_parse_plan(plan)), 1)
                    trace = execute_plan_trace(domain, domain, problem, plan, stop_on_deviation=True)
                    self.assertTrue(trace["goal_reached"])
                    problem = problem_from_state(problem, trace["steps"][-1]["observed"]["post_state"])
                    for completed in goals[:goal_index + 1]:
                        for atom in completed.removeprefix("(and ").removesuffix(")").split(")"):
                            if atom.strip():
                                self.assertIn(atom.strip() + ")", problem.split("(:goal")[0])


if __name__ == "__main__":
    unittest.main()
