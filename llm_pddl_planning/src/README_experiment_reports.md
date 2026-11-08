# Experiment summaries and plots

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
