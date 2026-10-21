"""End-to-end test: evolve search stops early once a candidate reaches
SOLUTION_FOUND, instead of consuming the full iteration budget.

A local mock OpenAI-compatible server always returns the ground-truth domain
PDDL, so the first evolved candidate scores 2.0 (SOLUTION_FOUND) and the
controller's target_score check should terminate the loop after the first
iteration. Without early stopping, all `turns` iterations would run.

Run from the repo root:
    PYTHONPATH="llm_pddl_planning/src:openevolve" \
        llm_pddl_planning/.venv/bin/python llm_pddl_planning/tests/test_evolve_early_stop.py
"""

import json
import logging
import os
import threading
import unittest
from http.server import BaseHTTPRequestHandler, HTTPServer

HERE = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.abspath(os.path.join(HERE, "..", ".."))
SRC = os.path.join(HERE, "..", "src")
sys_path_added = False
import sys
if SRC not in sys.path:
    sys.path.insert(0, SRC)
if os.path.join(REPO_ROOT, "openevolve") not in sys.path:
    sys.path.insert(0, os.path.join(REPO_ROOT, "openevolve"))
# The vendored openevolve imports `llm_pddl_planning.src.*` (namespace
# packages) inside its worker processes, so the repo root must be importable.
if REPO_ROOT not in sys.path:
    sys.path.insert(0, REPO_ROOT)
os.environ["PYTHONPATH"] = os.pathsep.join(
    [REPO_ROOT, os.path.join(REPO_ROOT, "openevolve"), SRC]
    + ([os.environ["PYTHONPATH"]] if os.environ.get("PYTHONPATH") else [])
)

logging.basicConfig(level=logging.WARNING)

DATA = os.path.join(HERE, "..", "data")
FD_PY = os.path.join(SRC, "downward-release-22.06.1", "fast-downward.py")
VAL_BIN = os.path.join(HERE, "..", "val-src", "build", "linux64", "Release", "bin", "Validate")

FD_AVAILABLE = True
try:
    import fast_downward  # noqa: F401
except Exception:
    FD_AVAILABLE = False


class MockLLMHandler(BaseHTTPRequestHandler):
    """OpenAI-compatible chat completions endpoint returning a fixed payload."""

    response_text = ""
    request_count = 0

    def log_message(self, *args):
        pass

    def do_POST(self):
        MockLLMHandler.request_count += 1
        length = int(self.headers.get("Content-Length", 0))
        self.rfile.read(length)
        body = {
            "id": "chatcmpl-mock",
            "object": "chat.completion",
            "created": 0,
            "model": "mock",
            "choices": [
                {
                    "index": 0,
                    "message": {"role": "assistant", "content": MockLLMHandler.response_text},
                    "finish_reason": "stop",
                }
            ],
            "usage": {"prompt_tokens": 1, "completion_tokens": 1, "total_tokens": 2},
        }
        payload = json.dumps(body).encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        self.wfile.write(payload)


@unittest.skipUnless(FD_AVAILABLE, "fast_downward bindings not available")
class TestEvolveEarlyStop(unittest.TestCase):
    def test_stops_at_solution_found(self):
        # Work from the repo root: make_evolve_config resolves
        # openevolve/configs/default_config.yaml relative to the cwd.
        os.chdir(REPO_ROOT)

        # The default evolve config resolves ${OPENAI_API_KEY} at load time.
        os.environ.setdefault("OPENAI_API_KEY", "dummy")
        os.environ.pop("OPENAI_BASE_URL", None)

        from domains import Domain, PDDLEnv
        from evaluation import PlanRatings
        from planning import evolution_search, PlanningStrategy
        from gpt_client import GPTConfig
        from ml_collections import ConfigDict
        from utils import wrap_code

        target_domain = Domain(os.path.join(DATA, "ood_domains"), "grippers")
        template = target_domain.get_domain_template_pddl()

        # In func_based_evolution mode the workers apply Python modification
        # calls (three-function interface) to the parent PDDL, so the mock LLM
        # must return the correct grippers domain as modification code.
        modification = "\n".join([
            "add_or_update_predicates([",
            '    "(at-robby ?r - robot ?x - room)",',
            '    "(at ?o - obj ?x - room)",',
            '    "(free ?r - robot ?g - gripper)",',
            '    "(carry ?r - robot ?o - obj ?g - gripper)",',
            "])",
            "modify_action('move', ['(at-robby ?r ?from)'], "
            "['(at-robby ?r ?to)', '(not (at-robby ?r ?from))'])",
            "modify_action('pick', ['(at ?o ?room)', '(at-robby ?r ?room)', '(free ?r ?g)'], "
            "['(carry ?r ?o ?g)', '(not (at ?o ?room))', '(not (free ?r ?g))'])",
            "modify_action('drop', ['(carry ?r ?o ?g)', '(at-robby ?r ?room)'], "
            "['(at ?o ?room)', '(free ?r ?g)', '(not (carry ?r ?o ?g))'])",
        ])

        # The mock LLM always responds with the correct modification.
        MockLLMHandler.response_text = wrap_code(modification, lang="python")
        MockLLMHandler.request_count = 0
        server = HTTPServer(("127.0.0.1", 0), MockLLMHandler)
        port = server.server_address[1]
        threading.Thread(target=server.serve_forever, daemon=True).start()

        try:
            import yaml
            import planning as planning_mod

            # Capture openevolve logs to verify the target-score break fired.
            log_records = []
            class _Capture(logging.Handler):
                def emit(self, record):
                    log_records.append(record.getMessage())
            capture = _Capture()
            capture.setLevel(logging.INFO)
            logging.getLogger("openevolve").setLevel(logging.INFO)
            logging.getLogger("openevolve").addHandler(capture)
            logging.getLogger("openevolve.process_parallel").setLevel(logging.INFO)
            logging.getLogger("openevolve.process_parallel").addHandler(capture)
            logging.getLogger("openevolve.controller").setLevel(logging.INFO)
            logging.getLogger("openevolve.controller").addHandler(capture)

            class StubGPTClient:
                class _Cfg:
                    model_name = "mock"
                config = _Cfg()

            gpt_client = StubGPTClient()
            config_path = planning_mod.make_evolve_config(
                turns=5, best_of_n=1, user_input="init", gpt_client=gpt_client,
                target_domain_template_pddl=template,
            )
            # Point the evolve LLM at the mock server.
            with open(config_path) as f:
                cfg_data = yaml.safe_load(f)
            for section in ("models", "evaluator_models"):
                for m in cfg_data["llm"][section]:
                    m["api_base"] = f"http://127.0.0.1:{port}/v1"
                    m["api_key"] = "dummy"
            with open(config_path, "w") as f:
                yaml.dump(cfg_data, f)

            env = PDDLEnv(fd_py_path=FD_PY, val_bin_path=VAL_BIN, fd_search_time_limit=60)
            target_problem_pddl, _, _ = target_domain.get_task(0)

            import tempfile
            from evaluation import PlanningEvaluator
            from pddl_utils import PDDLObj

            with tempfile.TemporaryDirectory() as d:
                flags = ConfigDict(dict(
                    use_trace_eval=True,
                    trace_store_path=os.path.join(d, "traces.json"),
                    trace_initial=2, trace_growth_batch=2, trace_max=10,
                    trace_goal_check_every=1, trace_seed_base=42, trace_walk_steps=4,
                    trace_growth_pool=1, trace_max_feedback_failures=3,
                    random_walk_task_timeout_s=120.0,
                ))
                evaluator = PlanningEvaluator(
                    env=env,
                    target_domain_pddl=target_domain.get_domain_pddl(),
                    target_problem_pddl=target_problem_pddl,
                    target_gen_problem_pddl=target_problem_pddl,
                    rw_feedback=True,
                    predicate_descriptor_py="def describe_predicate(*a, **k): return ('', '')",
                    exp_flags=flags,
                    bi_rw_feedback=True,
                )
                pddl_obj = PDDLObj.from_pddl_str(template, domain_pddl_template=template)

                eval_calls = {'n': 0}
            orig_rate_domain = evaluator.rate_domain

            async def counting_rate_domain(*args, **kwargs):
                eval_calls['n'] += 1
                return await orig_rate_domain(*args, **kwargs)

            evaluator.rate_domain = counting_rate_domain

            import planning
            # Patch make_evolve_config to return our mock-pointed config.
            orig = planning.make_evolve_config
            planning.make_evolve_config = lambda *a, **k: config_path
            try:
                best_score, best_code, _conv, iterations = planning.evolution_search(
                    turns=5,
                    time_limit_seconds=600,
                    start_time=0.0,
                    conv_id="c",
                    user_input="init",
                    gpt_client=gpt_client,
                    planning_evaluator=evaluator,
                    pddl_obj=pddl_obj,
                    planning_strategy=PlanningStrategy(turns=5, best_of_n=1),
                    best_rating=float("-inf"),
                    target_domain_template_pddl=template,
                )
            finally:
                planning.make_evolve_config = orig

            self.assertEqual(best_score, PlanRatings.SOLUTION_FOUND)
            # Early stop: the mock returns the correct domain, so the first
            # evolved candidate solves. Evaluations must stop there instead of
            # running all 5 iterations (initial program + 1 child + slack).
            self.assertLessEqual(eval_calls['n'], 3)
            # Direct evidence the target-score branch fired in the controller.
            self.assertTrue(
                any("Target score" in m for m in log_records),
                "expected 'Target score ... reached' in openevolve logs; got: "
                + repr([m for m in log_records if 'core' in m or 'top' in m])[:400],
            )
            print(
                f"\nearly-stop OK: best={best_score}, "
                f"evaluations={eval_calls['n']}, llm_requests={MockLLMHandler.request_count}, "
                f"iteration_found={iterations}"
            )
        finally:
            server.shutdown()


if __name__ == "__main__":
    unittest.main(verbosity=2)
