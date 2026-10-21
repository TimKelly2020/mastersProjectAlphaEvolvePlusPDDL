# Trace-Based Regression Evaluation for PDDL Acquisition

This module replaces the fixed battery of 100 random walks with a
**progressive, replay-based conformance check** that needs far fewer
environment interactions and gives the LLM precisely localized feedback.

## Motivation

The legacy evaluator (`use_trace_eval=False`) scores a candidate domain by
running ~100 random walks in both directions (target→gen and gen→target) and
checking only *action executability* (preconditions). It has three drawbacks:

1. **Effects are never checked** — a domain with correct preconditions but
   wrong effects scores perfectly until a planner happens to fail.
2. **No regression memory** — an edit that fixes action A but breaks action B
   is only caught if a fresh random walk happens to exercise B.
3. **One counterexample per turn** — 100 walks run, but only the first
   failure is reported; the rest of the diagnostic signal is discarded.

## How it works

1. **Trace store** ([trace_store.py](trace_store.py)): deterministic, seeded
   random walks are executed **once** in the ground-truth environment and the
   full `(state, action, next_state)` sequence is persisted per task.

2. **Predicate mapping** ([predicate_mapping.py](predicate_mapping.py)): the
   target→generated predicate correspondence is inferred automatically from
   the `:init` sections of the ground-truth and generated problems (option
   (a) — no LLM involvement).

3. **Replay** (`PDDLEnv.replay_trace_with_mapping`): each stored trace is
   replayed step-by-step in the *generated* environment. For every step it
   checks (a) applicability and (b) that the resulting state, translated
   through the predicate mapping, exactly equals the recorded ground-truth
   state.

4. **Progressive growth** (`PlanningEvaluator._rate_domain_with_traces`): the
   suite starts small and grows only while traces keep failing. The planner is
   invoked periodically to check goal achievability; when the goal is reached
   **and** every stored trace replays exactly, evaluation returns
   `SOLUTION_FOUND` and stops growing the suite.

5. **Localized feedback** (`PDDLEnv.build_trace_failure_feedback`): for the
   first divergent step the feedback names the action and, for post-state
   mismatches, the exact facts that are **MISSING** (must be added / not
   deleted) or **PRESENT** (must be removed / deleted). Up to
   `trace_max_feedback_failures` distinct failing actions are reported per
   turn.

## Configuration (`exp_flags`)

| Flag | Default | Meaning |
|------|---------|---------|
| `use_trace_eval` | `True` | Toggle trace evaluation (falls back to random walks) |
| `trace_store_path` | `<run_exp_dir>/trace_store.json` | Where traces persist |
| `trace_initial` | `4` | Traces in the starting suite |
| `trace_growth_batch` | `4` | Traces added per growth step |
| `trace_growth_pool` | `4` | Evaluations per growth step |
| `trace_max` | `100` | Hard cap on suite size |
| `trace_goal_check_every` | `2` | Evaluations between goal attempts |
| `trace_seed_base` | `42` | Base seed for deterministic walks |
| `trace_walk_steps` | `5` | Steps per walk (grows with suite) |
| `trace_max_feedback_failures` | `3` | Distinct failures reported per turn |
| `rw_total_walks` | `100` | (legacy path) random walks per evaluation |

## Testing

Unit tests (no LLM required):

```bash
PYTHONPATH=src python tests/test_trace_evaluation.py
```

Integration measurement (scripted LLM, compares both evaluators on grippers):

```bash
PYTHONPATH="src:../openevolve" python tests/integration_scripted_llm.py
```

A full LLM-driven comparison (greedy / evolve) requires `OPENAI_API_KEY` /
`OPENAI_BASE_URL` and is run via `reproduce.sh` with
`--cfg.exp_flags.use_trace_eval=True/False`.
