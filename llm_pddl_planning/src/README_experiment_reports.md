# Experiment summaries and plots

## Sequential-goal experiment (experimental)

### Synthetic protocol suite

The default sequential pilot now uses `synthetic_protocol_01` through
`synthetic_protocol_12`. These are independently synthesized propositional
transition systems, not adaptations of any benchmark domain or of the earlier
transport or assembly models. Four generator topologies vary how action
preconditions depend on state variables: local, modular, hub and distributed.
The action-dependency graphs are not isomorphic under renaming according to
their distinct labeled graph hashes. They nevertheless all share one broad
design: twelve Boolean variables encoded by paired predicates, with reversible
guarded updates and a connectivity backbone. They are **not twelve unrelated
planning paradigms**.

Each system has 67 parameterless action schemas, 31 predicates, and 16,384
reachable states. For comparison, 15 representative benchmark domains already
in the repository have 3–12 action schemas. A second check compared the sets
of `(precondition count, add count, delete count)` action shapes against nine
local benchmark domains: the largest set Jaccard overlap across 108 pairs was
0.25, ignoring names and parameter counts. These are coarse structural checks,
not a proof of dissimilarity: they ignore variable bindings and deeper behavior.
Boolean planning systems and related puzzles may appear in ICAPS or elsewhere,
and no exhaustive benchmark or training-data comparison has been performed.

The generated tasks have three cumulative goals with ordered milestone actions,
so a later goal cannot already be complete when the previous goal is first
reached. Exact breadth-first search in the synthesized transition graph found
shortest paths of 6–8 actions to the first goal and 4–7 actions to each later
goal from the generator's chosen witness state. A planner may reach an earlier goal in a different state, so
these later numbers are not bounds for every actual run. Longer plans do not
prove that an LLM requires multiple candidate iterations. The model-difficulty
calibration has not been run. Two distinct reachable states are supplied for
held-out walks; their transitions can overlap training evidence.

To generate another system without overwriting existing files:

```bash
python llm_pddl_planning/src/generate_synthetic_protocol.py \
  --output PATH --seed 5100 --topology local
```

The other topology options are `modular`, `hub` and `distributed`.
`generation.json` records connectivity, the witness-state distances and a
domain hash. The sequential pilot supplies both the true **predicate
declarations** and a generated natural-language description
(`CONTINUAL_INFER_PREDICATES=False`, `CONTINUAL_INCLUDE_DESCRIPTION=True`,
run-tag suffix `-givenpred-described`). The description identifies binary
channel values, reversible command pairs, phases and milestone commands, but
does not give exact guards or effects. Both feedback arms receive it.
Candidates must preserve the predicate vocabulary exactly. These descriptions
describe abstract control protocols, not twelve independent real-world domains.

The corrected replay evaluator preserves applicable no-op actions that the
planner otherwise removes. The updated sequential checkpoint identity is
`sequential-v3`; earlier checkpoints are not resumed or combined with it.

### Earlier transport and assembly suite

`generate_anonymous_domains.py --output PATH --seed N --stages 2` generates an
original typed-STRIPS transport-and-access instance; `--stages 3` adds an
access dependency and `--variant tool` adds a tool precondition and parameter.
`--family assembly` generates a different family requiring components to be
installed and used to power and assemble products at a remote station.
Seeds consistently replace domain, action, predicate, type and object names
with opaque symbols. The eight prepared instances comprise six facility and
two assembly instances, not eight independent families; they are not yet
calibrated for search difficulty. Opaque names do not conceal PDDL structure,
signatures, or the initial and goal facts. No natural-language description or
true action definition is sent to the model.

Candidates with an empty `(:predicates)` section are accepted (a dummy
predicate is inserted for parsing, matching template normalization); the
planner then rejects them, which produces ordinary failure feedback. Responses
that fail extraction, parsing, signature checks or planning are recorded, and
the two most recent errors are shown in the next prompt so the model can
correct them. Runs made before this error feedback existed used identity
`sequential-v1` and are not resumed by current (`sequential-v2`) runs.

The runner reads `goals.json` in order. When a goal succeeds, its true
post-state is carried forward, and candidates and search evidence are retained.
A candidate may complete multiple goals. Failure leaves the current goal's
starting state intact; trace mode collects the applicable plan prefix and
walks from the failure point (or from the goal's starting state with `initial`).
After evidence exists, replay candidates are first scored against it; only a
candidate scoring 1 is planned for the goal again. Failed plans add evidence.
Both methods continue proposing candidates after all goals succeed, until the
configured proposal budget or time limit. After completion they are assessed
against the last goal's starting state. A time limit can truncate the budget;
inspect each task's `status` and candidate count rather than assuming equal
numbers of proposals.

At every success, the domain is scored on transitions from two independently
seeded held-out initial states; the checkpoint records the per-goal score,
applicability, transition count and per-action scores. The held-out mean weights
transitions equally, not actions or states. Before scoring, exact transitions
already observed in training evidence or true replay traces are excluded;
the checkpoint records the exclusion count. Different arms can therefore have
different held-out sample sizes, and evaluation fails explicitly if no unseen
transitions remain. The held-out sample may miss actions and is not proof of
domain equivalence. It is never used in prompts or parent selection. The final
held-out score evaluates the selected candidate, while the separate existing
bidirectional random-walk metric uses the original first-goal problem.

Greedy uses the best candidate at the start of each turn; evolve samples a
parent from the top half and up to three other candidates for inspiration.
The checkpoint contains parent and inspiration IDs, counts, the fraction of
distinct normalized candidate texts, and evaluation/rescoring histories.
Text diversity is not semantic diversity. As evidence grows, replay candidates
are rescored on the shared accumulated evidence. Validation-only candidates
are rescored on the current goal when the goal changes; they receive no
transition feedback. Before any replay evidence exists, replay candidates use
the same goal-based score rather than a correspondence score. The arms compare
whole feedback-and-selection strategies, not just trace presence. Replay requires no state divergence;
validation-only accepts a plan that reaches the true goal even if predicted
states differ. This is a further success-definition confound.

Inspect the planned 240-run matrix (twelve protocols, five seeds, two methods,
two feedback conditions) with:

```bash
python llm_pddl_planning/src/pilot_comparison.py --sequential --dry-run
```

Omit `--dry-run` to run it after configuring the provider. Settings such as
`SEEDS`, `BEST_OF_N`, `SEARCH_TURNS`, `TIME_LIMIT_SECONDS` and
`CONTINUAL_WALK_STRATEGY` may be set in the environment or `.env.experiment`.
The sequential pilot defaults to four training walks of eight steps per
evidence round, preferring less-sampled applicable actions within the batch;
held-out walks use separate seeds and initial states. These settings increase
coverage but do not guarantee that all actions will be observed.
Default budget is five turns of three proposals, subject to the time limit.
Each completed proposal is atomically checkpointed. Resuming with the same tag
and configuration repeats an interrupted proposal; its uncheckpointed time is
not counted. An already time-limited or completed task is not extended on
resume. The report writes `sequential_goals.csv` and task/domain summaries.
The live terminal chart shows completed goals and the last goal's held-out
score.

For a four-arm smoke pilot on one protocol and seed:

```bash
SEEDS=42 SEARCH_TURNS=2 BEST_OF_N=1 python llm_pddl_planning/src/pilot_comparison.py \
  --sequential --domain synthetic_protocol_01 --tag YOUR_NEW_TAG
```

Reusing a tag requires identical configuration. Identical transition scores are
cached within a run. The native planner library is staged once per run in a
private temporary directory to reduce repeated cross-filesystem copies;
distinct states still require separate isolated planner translations. The
pilot measures behavior and runtime, not statistical significance.

## Correspondence-guided continual search

### Paired domain pilot

Run `python llm_pddl_planning/src/pilot_comparison.py --dry-run` to inspect
the five-domain pilot, or omit `--dry-run` to start it. The pilot uses
`keyed_vault` and `crate_corridor`, original typed-STRIPS domains inspired by
keys-and-doors and crate pushing, plus the already-present `logistics00`,
`depot`, and `mprime` domains. The new domains are original, not copies of
PDDLGym files. Their simple first problems are calibration cases, not proven
to be difficult. Mprime is a resource-constrained relative of Mystery, not the
same benchmark. Their source and compatibility research is in
`../../docs/research/planning-benchmark-domains-for-llm-pddl-evaluation.md`.

The default pilot has 40 runs: five domains, seeds 42 and 43, greedy and
evolve, each with correspondence trace feedback or validation-only feedback.
Both conditions use the same parent selection and candidate budget. In the
validation-only arm each proposed goal plan is validated without trace replay
or random-walk feedback during search; an independently seeded held-out
correspondence and the existing bidirectional random-walk metric are computed
after search for both arms. Success semantics differ: trace feedback rejects
a plan at its first predicted-state divergence, while the baseline accepts a
plan if the true-domain validator confirms goal achievement. The walk method
defaults to `failure_prefix`, and results of the two conditions use distinct
run tags. A single shared rate limiter and two workers apply across all arms.
`--tag TAG` selects a reproducible tag for resuming the same settings.

The legacy score remains the default for backwards compatibility. To run the
new search with the comparison launcher, use a **new** `RUN_TAG` and set
`CONTINUAL_SCORE=correspondence` and `CONTINUAL_WALK_STRATEGY=initial` or
`failure_prefix` in `.env.experiment` or the environment. The comparison runner
adds the score mode and strategy to the run tag, so its live dashboard and
reports do not mix these runs with legacy runs. Do not resume a legacy
checkpoint as a correspondence run.

The optional settings `CONTINUAL_WALK_COUNT` (default 2),
`CONTINUAL_WALK_LENGTH` (default 5), and `CONTINUAL_HELDOUT_WALK_COUNT`
(default 2) control walks collected per evidence revision and the independent
final assessment. Equivalently, set `--cfg.continual_score=correspondence`,
`--cfg.continual_walk_strategy`, `--cfg.continual_walk_count`,
`--cfg.continual_walk_length`, and `--cfg.continual_heldout_walk_count` in a
direct invocation. Correspondence search requires trace feedback.

The first valid candidate is planned for the goal and its predicted plan is
executed in the true model only up to the first inapplicable action or first
different positive grounded post-state. If the true goal is reached before any
deviation, the run succeeds without a training score. Otherwise the applicable
goal-plan transitions and true-domain random-walk transitions are cached.
For each transition, every candidate action is applied independently from its
recorded true pre-state. Its score is the mean Jaccard similarity
`|predicted ∩ true| / |predicted ∪ true|` of the positive grounded post-state
facts; two empty sets score 1, and an inapplicable action scores 0. The fraction
of applicable actions is also recorded. The score is a sample-based measure,
not proof that the learned domain is correct.
Candidate problems omit initial facts whose predicates the candidate does not
declare; those facts remain in the reference state and count against the
candidate's score. Cost initializers for functions absent from the candidate
and the problem's optimization metric are omitted when planning in the
candidate; goal satisfaction and predicate-state correspondence are unchanged.
Numeric action costs are not part of the correspondence score.

With `initial`, walks start from the problem initial state. With
`failure_prefix`, walks start from the true state immediately after a
divergent but applicable action, or immediately before an inapplicable action.
When no plan is found or the planner rejects the model, the prefix is empty and walks start at the initial state;
the fallback is recorded. If no true transitions can be collected, the run
fails explicitly rather than assigning a misleading score.

After a candidate scores 1, the goal is planned and executed again. If it
fails, its goal-plan transitions and new walks are added and **all** valid
previous candidates are rescored on the enlarged shared evidence set. Greedy
samples all candidates in a turn from the incumbent at the start of that turn;
ties retain the earlier candidate. Evolution samples parents from the top half
of the accumulated population and up to three other candidates for inspiration.
This correspondence-mode evolutionary population is separate from the legacy
OpenEvolve MAP-Elites implementation. Both methods use the same candidate
budget and the same number and length of walks per evidence revision, with
deterministic training and held-out seeds. The total number of evidence
revisions may differ, and their evidence need not be identical: failure-prefix
states and the timing of further evidence depend on each method's proposed
domains. Scores shown for prior candidates
are their scores on the **current** evidence, not historical scores.

The final held-out correspondence uses separately seeded initial-state walks;
it is never used to select candidates. Its result is stored as
`heldout_correspondence`. The existing final bidirectional random-walk score
remains a separate metric. The independently seeded walks may revisit training
transitions; they are not guaranteed to be disjoint.

`rw_analysis/plot_search_progress.py` generates a JSON summary and charts for
completed greedy and evolution search runs. It is also run by `reproduce.sh`
after the experiment arms finish.

The report includes:

- Random-walk score by iteration and best score so far, averaged across
  candidates and runs within each domain, then across domains with equal
  weight.
- A grouped bar chart comparing greedy and evolution on task success, overall
  random-walk score, target-to-generated score, and generated-to-target score.
- `experiment_summary.json` with the metric means, domain counts, and
  standard errors across domains; and `iteration_curves.csv` with iteration
  aggregates.

Archived runs recorded with the retired trace-based evaluator are excluded so
the method comparison uses random-walk evaluation consistently. Historical
run outputs are left intact.

To generate reports manually:

```bash
PYTHONPATH=src python src/rw_analysis/plot_search_progress.py \
  --experiments-dir ./experiments/paper_table_2 \
  --output-dir ./experiments/paper_table_2/reports
```

Run this command from the `llm_pddl_planning` directory.

Evolution runs need per-iteration progress records in their `search_progress`
directory for the iteration charts. Older runs without those records are
omitted from iteration curves; their final metrics can still appear in the
summary and method comparison.

## Trace-guided continual learning

### Prepared comparison study

`bash run_comparison.sh --dry-run` prints the study matrix without running
models. To prepare credentials and quota settings, run
`bash scripts/setup_experiment_env.sh` from the repository root. The wizard
stores the key, base URL, model, input tokens/minute and requests/minute in
`.env.experiment`, which Git ignores. The key must be entered by the user;
do not paste it in chat or run the wizard with shell tracing enabled. Check
filesystem and Windows ACLs when the workspace is on a shared Windows drive.
The loader reads only KEY=value entries without executing shell commands.
Already-exported environment variables override the file.

The shortened default study is 40 runs: 10 domains × 2 seeds (`42,43`) ×
2 methods, with template input and trace feedback. It uses three sequential
proposals per turn, five turns, one task and 20 bidirectional final walks
(10 in each direction). Override `SEEDS`, `BEST_OF_N`, `SEARCH_TURNS`,
`TIME_LIMIT_SECONDS`, `RANDOM_WALK_COUNT`, `RANDOM_WALK_BATCH_SIZE`, or
`RUN_TAG` in the environment. The walk count must be even. A later ablation
can select `COMPARISON_INPUT=description` or `COMPARISON_FEEDBACK=validation`;
give each separate invocation a distinct run tag. Final random walk
evaluations are additional to the search time limit and can be costly.

Runs use two workers by default (`EXPERIMENT_WORKERS`) and at most two
simultaneous walks per run (`RANDOM_WALK_BATCH_SIZE`). OOD runs all finish
before either ConnectR domain starts. A per-user local SQLite limiter shares
the configured `LLM_INPUT_TPM` and `LLM_REQUESTS_PER_MINUTE` budgets across
the experiment processes and their retries. Token counts are estimated, not
provider billing counts; choose conservative budgets, and account for other
clients, output-token and daily quotas, which this limiter cannot enforce.
An estimated request larger than the input budget fails explicitly. Only one
comparison launcher per user is allowed at a time. Each job writes its own
`launcher.log`; a nonzero exit stops remaining work and prevents a misleading
aggregate report. To resume, use the same `RUN_TAG` and settings with
`RESUME_CONTINUAL=True`. Run `bash run_comparison.sh` only when ready.
The eight OOD domains are exploratory selections, not proven to be of
intermediate difficulty. The two ConnectR domains are run last. No separate
IPC benchmark directories are selected.

Both input conditions provide the original action-only PDDL template and
known problem. `description` additionally provides `domain.nl`; `template`
does not. Both start with an empty predicate declaration, and the model must
infer declarations from the supplied information. Problem PDDL may itself
reveal predicate names and arguments, and the natural-language descriptions
may reveal action semantics. The original template files, including ConnectR,
are left unchanged. Candidates must preserve domain, type, constant, action and
parameter signatures; predicate declarations may vary.

In the `trace` condition, the generated plan is independently replayed in the
candidate and reference models, and state and applicability differences are
fed back to the model. In `validation`, VAL checks the generated plan against
the reference domain and goal but no trace replay or state differences are
produced or fed back. The validation arm selects using goal-validity alone
(2 for a valid goal-reaching plan, otherwise 0 when a plan is found);
the trace arm uses its existing execution-progress score. Consequently this
is a comparison of the complete feedback-and-selection strategies, not an
isolated test of prompt content. Exact state-fact comparison requires
consistent predicate names and arguments across the generated and reference
domains; there is no semantic predicate matching.

The report keeps input and feedback conditions separate. In
`continual_domain_means.csv`, each domain/method/condition has means and
contributing counts for final random-walk metrics, goal success, selected
score, attempts, search time, selected best turn and iterations used.
`iteration_to_goal_mean` averages **successful runs only**, with its own
count; failures are not assigned a fictitious turn. Per-condition domain
charts show final random-walk scores and turns to goal with success counts.
Seed labels pair configurations, but do not guarantee identical model
sampling or equal wall-clock budgets across providers. Missing or failed
random-walk evaluations are excluded and their counts remain visible.
The terminal dashboard in `llm_pddl_planning/src/live_plot_terminal.py`
shows completed seed means for the currently selected input/feedback condition;
by default it follows the latest task in the same timestamped batch. Pass a
seed directory to pin it to a particular run. It requires `plotext` 5.x.
When a comparison starts, the launcher attempts to open a separate terminal
window automatically (Windows Terminal on WSL, or `x-terminal-emulator` on
Linux). It waits for the new batch's first checkpoint and follows only that
batch. Closing the chart window does not stop the experiment. If no terminal
is available or the launch fails, the experiment continues and prints a
command to open the dashboard manually. Set `OPEN_LIVE_CHART=False` to skip
the window, including on headless machines. A dry run never opens it.

Set `EXPERIMENT_MODE=continual` when running `reproduce.sh` to use the
trace-guided experiment instead of the default experiment. For example:

```bash
EXPERIMENT_MODE=continual TARGET_DOMAINS=ood_domains:abyssal_expedition \
  EXPERIMENT_VARIANTS=greedy,evolve MAX_TASKS=1 RUN_TAG=continual-example \
  bash reproduce.sh
```

Configure the provider and model using the usual `OPENAI_API_KEY`,
`OPENAI_BASE_URL`, and `MODEL_NAME` variables. The model receives the problem
PDDL and the domain template with the reference predicate declarations, but no
natural-language descriptions or reference action definitions. It proposes a
full domain, a planner finds a plan, and execution against the reference
environment records predicted and observed states. The next proposal sees the
accumulated traces. Each attempt starts from the problem's initial state.
Each trace step includes `state_differences` for both `pre_state` and
`post_state`, with exact `expected_only` and `observed_only` fact lists.
Predicate, arguments and negation are compared; these lists do not identify
the true model's missing preconditions. On resume, older saved traces are
enriched before they are used in a subsequent prompt.

The model sees `compact-traces-v1`: each trace has candidate ID, goal status,
and per-step action, applicability, missing-action flags and pre/post state
differences, or an error. Full state lists remain in the task checkpoint.
The complete system and user prompt is limited to 400,000 UTF-8 bytes (a
conservative byte budget, not an exact provider token count). The newest
complete traces are retained first; the prompt states how many oldest traces
were omitted. If even the fixed prompt or newest compact trace cannot fit,
the run fails explicitly rather than silently dropping it. Each attempted
prompt is recorded in `prompt_history`, including its format, size, included
candidate IDs and omissions; completed candidates also record the metadata.
Runs resumed from older checkpoints can therefore mix the old full-trace
prompts and this compact format; old candidates without metadata predate it.

Greedy retains the highest-scoring candidate; evolve samples parents and
inspirations from the OpenEvolve population database. This mode runs its
trace-feedback loop sequentially rather than using OpenEvolve's parallel
controller. A task stops on observed goal success, the configured
`SEARCH_TURNS` limit, or the search time limit checked between attempts.
`BEST_OF_N` proposals
are evaluated sequentially per turn, so each can use the preceding trace.
`continual_task_<index>.json` contains candidates and traces;
`continual_summary.json` records per-task outcomes and timings. After each task,
the selected valid generated domain is assessed with a configurable
bidirectional random-walk budget (100 by default for `reproduce.sh`, 20 for
the shortened comparison), using the original
random-walk evaluator with that task's original problem in both
domains. The `random_walk_evaluation` entry in each file contains `rw_score`,
`rw_t_to_gen_frac`, and `rw_gen_to_t_frac` when completed, plus evaluation
time. It is separate from the trace-based search score. Failed or incomplete
evaluations are recorded as `failed` without scores; if no valid candidate was
selected, the evaluation is `skipped`. Continual runs generate a separate
report, rather than mixing them with standard runs: `continual_tasks.csv`
contains one row per task, `continual_summary.json` includes those rows and
domain-weighted method means, and `continual_comparison.png` and `.pdf`
compare goal success and final random-walk scores. Per-domain charts in
`domains/<domain>/` show trace scores by attempt and final walk scores.
Failed or skipped walk
evaluations are omitted from walk means, and the summary records the number
of domains contributing to each metric. Task elapsed times marked incomplete
are lower bounds. Reports include only the runs selected by the current
launcher invocation and are enabled by `GENERATE_EXPERIMENT_REPORT=True`.

To run both methods on the first task of every OOD directory from the
repository root:

```bash
domains=$(printf '%s\n' llm_pddl_planning/data/ood_domains/*/ | \
  sed 's#/$##; s#.*/##' | paste -sd, -)
RUN_TAG="continual-all-$(date +%Y%m%d-%H%M%S)"
EXPERIMENT_MODE=continual TARGET_DOMAINS="ood_domains:$domains" \
  EXPERIMENT_VARIANTS=greedy,evolve MAX_TASKS=1 TIME_LIMIT_SECONDS=14400 \
  GENERATE_EXPERIMENT_REPORT=True RUN_TAG="$RUN_TAG" bash reproduce.sh
```

Set `MODEL_NAME`, `OPENAI_BASE_URL`, and `OPENAI_API_KEY` for the intended
provider first. Reuse the printed/stored tag and same options with
`RESUME_CONTINUAL=True` after a crash. The final walk evaluation is outside
the search time limit and can take substantial additional time.

### Crash recovery

Each completed proposal is atomically checkpointed with its candidates, traces,
best domain, elapsed search time and evolution population. Chat records are
saved after model responses. To resume, rerun with the **same** `RUN_TAG`,
model, domain, search settings and task count, and set `RESUME_CONTINUAL=True`.
Completed arms and tasks are preserved; an unfinished proposal and an
interrupted final random-walk assessment are rerun. Search time already
checkpointed counts toward `TIME_LIMIT_SECONDS`, which can be increased when
resuming an unfinished task. A crash can lose time spent on the proposal in
progress, so resumed tasks are marked `elapsed_time_incomplete`.

Older checkpoints are recovered by rebuilding the evolution population from
saved candidates; the next random sampling choices may differ, and elapsed
search time before recovery was not recorded. Run summaries created after a restart also mark
their overall elapsed time as incomplete and LLM timing as
`llm_timing_since_resume_only`, rather than representing either as the full run.
Evaluation still uses the per-task problem and does not influence selection.
