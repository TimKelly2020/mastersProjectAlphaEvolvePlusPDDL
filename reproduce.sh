# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#

#!/usr/bin/env bash

set -o pipefail

# Use local Fast Downward installation from the workspace
FD_PY_PATH="./llm_pddl_planning/src/downward-release-22.06.1/fast-downward.py"
# Use the Linux build of VAL that we just compiled
VAL_BIN_PATH="./llm_pddl_planning/val-src/build/linux64/Release/bin/Validate"
OPENAI_API_KEY="${OPENAI_API_KEY:-}"
OPENAI_BASE_URL="${OPENAI_BASE_URL:-${OPENAI_API_BASE:-https://api.deepseek.com}}"
OPENAI_TIMEOUT_SECONDS="${OPENAI_TIMEOUT_SECONDS:-1500}"
OPENAI_MAX_RETRIES="${OPENAI_MAX_RETRIES:-0}"
WANDB_ENTITY="your-wandb-team"
WANDB_PROJECT="your-wandb-project"

# Ensure the openevolve package is importable
export PYTHONPATH="${PYTHONPATH}:$(pwd)/openevolve"

# Disable W&B uploads so runs are stored locally (no remote logging)
WANDB_MODE="disabled"
export WANDB_MODE 

MODEL_NAME="${MODEL_NAME:-deepseek-v4-pro}"
TIME_LIMIT_SECONDS="${TIME_LIMIT_SECONDS:-7200}" # 120 minutes by default
PROBLEM_TRANSLATION_CANDIDATES="${PROBLEM_TRANSLATION_CANDIDATES:-1}"
BEST_OF_N="${BEST_OF_N:-1}"
SEEDS="${SEEDS:-42}"
SEARCH_TURNS="${SEARCH_TURNS:-15}"
# Set EXPERIMENT_MODE=continual for trace-guided domain learning.
EXPERIMENT_MODE="${EXPERIMENT_MODE:-standard}"
RESUME_CONTINUAL="${RESUME_CONTINUAL:-False}"
case "${EXPERIMENT_MODE}" in
  standard) EXPERIMENT_MODE_SUFFIX="" ;;
  continual) EXPERIMENT_MODE_SUFFIX="-continual" ;;
  *) echo "Invalid EXPERIMENT_MODE='${EXPERIMENT_MODE}'. Use standard or continual." >&2; exit 1 ;;
esac
# Problem translation is off by default so the arms differ only in search
# procedure. Set PROBLEM_TRANSLATION_ACTIVE=True for end-to-end runs.
PROBLEM_TRANSLATION_ACTIVE="${PROBLEM_TRANSLATION_ACTIVE:-False}"
# Output lands in <MODEL>-<variant>[-<RUN_TAG>]; set a new RUN_TAG per attempt so
# old summaries/logs are never reused or appended to.
RUN_TAG="${RUN_TAG:-}"
# Quota guards (shared by greedy and evolve). LLM_INPUT_TPM throttles input
# tokens/min across all clients; LLM_MAX_PARALLEL=1 avoids concurrent requests;
# LLM_MAX_429_RETRIES is the number of Retry-After-aware retries before the run
# is marked failed (provider_quota_exhausted).
export LLM_INPUT_TPM="${LLM_INPUT_TPM:-}"
export LLM_MAX_PARALLEL="${LLM_MAX_PARALLEL:-1}"
export LLM_MAX_429_RETRIES="${LLM_MAX_429_RETRIES:-6}"
# Comma-separated search procedures to compare.
EXPERIMENT_VARIANTS="${EXPERIMENT_VARIANTS:-greedy,evolve}"

# Select the target data folder and domains together:
#   'domains:grippers,barman'                         (classic benchmarks)
#   'ood_domains:foo,bar'                             (OOD domains)
#   'connectR_Project:canonical_countable'             (canonical project)
# Defaults to the previous run: canonical_countable.
TARGET_DOMAINS="${TARGET_DOMAINS:-connectR_Project:canonical_countable}"

if [[ "${TARGET_DOMAINS}" != *:* ]]; then
  echo "Invalid TARGET_DOMAINS='${TARGET_DOMAINS}'. Expected <data_dir>:<domain>[,<domain>...]."
  exit 1
fi

TARGET_DATA_DIR="${TARGET_DOMAINS%%:*}"
DOMAIN_LIST="${TARGET_DOMAINS#*:}"
case "${TARGET_DATA_DIR}" in
  domains|ood_domains|connectR_Project) ;;
  *)
    echo "Invalid target data directory '${TARGET_DATA_DIR}'. Use domains, ood_domains, or connectR_Project."
    exit 1
    ;;
esac

if [[ -z "${DOMAIN_LIST}" || "${DOMAIN_LIST}" == ,* || "${DOMAIN_LIST}" == *, || "${DOMAIN_LIST}" == *,,* ]]; then
  echo "Invalid domain list in TARGET_DOMAINS='${TARGET_DOMAINS}'. Use comma-separated domain names."
  exit 1
fi

IFS=',' read -r -a TARGET_DOMAIN_NAMES <<< "${DOMAIN_LIST}"

for i in "${!TARGET_DOMAIN_NAMES[@]}"; do
  domain_name="${TARGET_DOMAIN_NAMES[$i]}"
  domain_name="${domain_name#"${domain_name%%[![:space:]]*}"}"
  domain_name="${domain_name%"${domain_name##*[![:space:]]}"}"
  if [[ -z "${domain_name}" ]]; then
    echo "Empty domain name in TARGET_DOMAINS='${TARGET_DOMAINS}'."
    exit 1
  fi
  TARGET_DOMAIN_NAMES[$i]="${domain_name}"
  if [[ "${domain_name}" == "canonical_countable" && "${TARGET_DATA_DIR}" != "connectR_Project" ]]; then
    echo "Domain 'canonical_countable' must use the connectR_Project data directory."
    exit 1
  fi
  if [[ "${domain_name}" == */* || ! -d "./llm_pddl_planning/data/${TARGET_DATA_DIR}/${domain_name}" ]]; then
    echo "Domain '${domain_name}' not found under ./llm_pddl_planning/data/${TARGET_DATA_DIR}."
    exit 1
  fi
done

printf 'Target selection: data_dir=%s domains=%s\n' \
  "${TARGET_DATA_DIR}" "$(IFS=,; echo "${TARGET_DOMAIN_NAMES[*]}")"

if [[ -z "${OPENAI_API_KEY}" ]]; then
  echo "Missing OPENAI_API_KEY. Export your provider API key first, for example:"
  echo "  export OPENAI_API_KEY='your_key_here'"
  echo "  export OPENAI_BASE_URL='https://api.deepseek.com'"
  exit 1
fi

if [[ -z "${PYTHON_BIN:-}" ]]; then
  if [[ -x "./.venv/bin/python" ]]; then
    PYTHON_BIN="./.venv/bin/python"
  else
    PYTHON_BIN="$(command -v python3 || command -v python)"
  fi
fi
export PYTHON_BIN

prefix_domain_output() {
  local domain_name="$1"
  local prefix="[${domain_name}] "
  while IFS= read -r line; do
    printf '%s%s\n' "$prefix" "$line"
  done
}

run_model() {
  local domain_name="$1"
  local seed="$2"
  local search_procedure="$3"
  local variant_name="$4"

  printf '[%s] Starting %s run (seed=%s)\n' \
    "$domain_name" "$variant_name" "$seed"

  local max_tasks="${MAX_TASKS:-5}"
  if [[ "$domain_name" == "canonical" || "$domain_name" == "canonical_countable" ]]; then
    max_tasks=1
  fi

  OPENAI_TIMEOUT_SECONDS="${OPENAI_TIMEOUT_SECONDS}" \
  OPENAI_MAX_RETRIES="${OPENAI_MAX_RETRIES}" \
  PYTHONUNBUFFERED=1 "${PYTHON_BIN}" llm_pddl_planning/src/main.py \
    --cfg.search_args.time_limit_seconds="${TIME_LIMIT_SECONDS}" \
    --cfg.gpt_args.model_name="${MODEL_NAME}" \
    --cfg.seed="${seed}" \
    --cfg.planning_strategy_args.best_of_n="${BEST_OF_N}" \
    --cfg.planning_strategy_args.turns="${SEARCH_TURNS}" \
    --cfg.max_tasks="${max_tasks}" \
    --cfg.problem_translation_args.active="${PROBLEM_TRANSLATION_ACTIVE}" \
    --cfg.problem_translation_args.n_candidates="${PROBLEM_TRANSLATION_CANDIDATES}" \
    --cfg.experiment_mode="${EXPERIMENT_MODE}" \
    --cfg.resume_continual="${RESUME_CONTINUAL}" \
    --cfg.target_domain_name="${domain_name}" \
    --cfg.target_data_dir="${TARGET_DATA_DIR}" \
    --cfg.env_args.fd_py_path="${FD_PY_PATH}" \
    --cfg.env_args.val_bin_path="${VAL_BIN_PATH}" \
    --cfg.gpt_args.api_key="" \
    --cfg.gpt_args.base_url="${OPENAI_BASE_URL}" \
    --cfg.wandb_args.entity="${WANDB_ENTITY}" \
    --cfg.wandb_args.project="${WANDB_PROJECT}" \
    --cfg.search_args.search_procedure="${search_procedure}" \
    --cfg.log_prefix="paper_table_2/${domain_name}/${MODEL_NAME}-${variant_name}${EXPERIMENT_MODE_SUFFIX}${RUN_TAG:+-${RUN_TAG}}" \
    ${EXTRA_MAIN_ARGS:-}
}

##################### Run Model (Table 2) #####################

IFS=',' read -r -a EXPERIMENT_VARIANT_NAMES <<< "${EXPERIMENT_VARIANTS}"
for variant_name in "${EXPERIMENT_VARIANT_NAMES[@]}"; do
  if [[ -z "${variant_name}" ]]; then
    echo "EXPERIMENT_VARIANTS must not contain empty entries."
    exit 1
  fi
  case "${variant_name}" in
    greedy)
      SEARCH_PROCEDURE="greedy"
      ;;
    evolve)
      SEARCH_PROCEDURE="evolve"
      ;;
    *)
      echo "Invalid EXPERIMENT_VARIANTS entry '${variant_name}'. Use greedy or evolve."
      exit 1
      ;;
  esac
done

printf 'Experiment variants: %s\n' "${EXPERIMENT_VARIANTS}"
CONTINUAL_REPORT_ARGS=()
IFS=',' read -r -a SEED_VALUES <<< "${SEEDS}"
for seed in "${SEED_VALUES[@]}"; do
  if [[ ! "$seed" =~ ^[0-9]+$ ]]; then
    echo "Invalid seed '$seed' in SEEDS." >&2
    exit 1
  fi
done
for domain_name in "${TARGET_DOMAIN_NAMES[@]}"; do
  for seed in "${SEED_VALUES[@]}"; do
    for variant_name in "${EXPERIMENT_VARIANT_NAMES[@]}"; do
      case "${variant_name}" in
        greedy) SEARCH_PROCEDURE="greedy" ;;
        evolve) SEARCH_PROCEDURE="evolve" ;;
      esac
      if [[ "${EXPERIMENT_MODE}" == "continual" ]]; then
        run_model "${domain_name}" "${seed}" "${SEARCH_PROCEDURE}" "${variant_name}" || exit $?
        CONTINUAL_REPORT_ARGS+=(--run-dir "./llm_pddl_planning/experiments/paper_table_2/${domain_name}/${MODEL_NAME}-${variant_name}${EXPERIMENT_MODE_SUFFIX}${RUN_TAG:+-${RUN_TAG}}/seed_${seed}")
      else
        run_model "${domain_name}" "${seed}" "${SEARCH_PROCEDURE}" "${variant_name}"
      fi
    done
  done
done

GENERATE_EXPERIMENT_REPORT="${GENERATE_EXPERIMENT_REPORT:-True}"
case "${GENERATE_EXPERIMENT_REPORT,,}" in
  true|1|yes|on)
    REPORT_EXPERIMENTS_DIR="${REPORT_EXPERIMENTS_DIR:-./llm_pddl_planning/experiments/paper_table_2}"
    REPORT_OUTPUT_DIR="${REPORT_OUTPUT_DIR:-./llm_pddl_planning/experiments/paper_table_2/reports${RUN_TAG:+-${RUN_TAG}}}"
    printf 'Generating experiment summary and plots from %s\n' "${REPORT_EXPERIMENTS_DIR}"
    if [[ "${EXPERIMENT_MODE}" == "continual" ]]; then
      "${PYTHON_BIN}" llm_pddl_planning/src/rw_analysis/plot_continual.py \
        "${CONTINUAL_REPORT_ARGS[@]}" --output-dir "${REPORT_OUTPUT_DIR}" || {
          echo "Continual experiment report generation failed." >&2
          exit 1
        }
    elif ! PYTHONPATH="${PYTHONPATH}:$(pwd)/llm_pddl_planning/src" \
      "${PYTHON_BIN}" llm_pddl_planning/src/rw_analysis/plot_search_progress.py \
      --experiments-dir "${REPORT_EXPERIMENTS_DIR}" \
      --output-dir "${REPORT_OUTPUT_DIR}"; then
      echo "Experiment summary and plot generation failed." >&2
      exit 1
    fi
    ;;
  false|0|no|off)
    echo "Skipping experiment report generation (GENERATE_EXPERIMENT_REPORT=${GENERATE_EXPERIMENT_REPORT})."
    ;;
  *)
    echo "Invalid GENERATE_EXPERIMENT_REPORT='${GENERATE_EXPERIMENT_REPORT}'. Use True or False." >&2
    exit 1
    ;;
esac
