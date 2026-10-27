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
TIME_LIMIT_SECONDS=7200 # 120 minutes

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
  echo "Missing OPENAI_API_KEY. Export your DeepSeek key first, for example:"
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

  printf '[%s] Starting %s run (seed=%s)\n' "$domain_name" "$search_procedure" "$seed"

  local max_tasks=5
  if [[ "$domain_name" == "canonical" || "$domain_name" == "canonical_countable" ]]; then
    max_tasks=1
  fi

  OPENAI_TIMEOUT_SECONDS="${OPENAI_TIMEOUT_SECONDS}" \
  OPENAI_MAX_RETRIES="${OPENAI_MAX_RETRIES}" \
  PYTHONUNBUFFERED=1 "${PYTHON_BIN}" llm_pddl_planning/src/main.py \
    --cfg.search_args.time_limit_seconds="${TIME_LIMIT_SECONDS}" \
    --cfg.gpt_args.model_name="${MODEL_NAME}" \
    --cfg.log_prefix="paper_table_2/${domain_name}/${MODEL_NAME}-${search_procedure}" \
    --cfg.seed="${seed}" \
    --cfg.planning_strategy_args.best_of_n=3 \
    --cfg.planning_strategy_args.turns=15 \
    --cfg.max_tasks="${max_tasks}" \
    --cfg.problem_translation_args.active=True \
    --cfg.problem_translation_args.n_candidates=3 \
    --cfg.target_domain_name="${domain_name}" \
    --cfg.target_data_dir="${TARGET_DATA_DIR}" \
    --cfg.env_args.fd_py_path="${FD_PY_PATH}" \
    --cfg.env_args.val_bin_path="${VAL_BIN_PATH}" \
    --cfg.gpt_args.api_key="${OPENAI_API_KEY}" \
    --cfg.gpt_args.base_url="${OPENAI_BASE_URL}" \
    --cfg.wandb_args.entity="${WANDB_ENTITY}" \
    --cfg.wandb_args.project="${WANDB_PROJECT}" \
    --cfg.search_args.search_procedure="${search_procedure}"
}

##################### Run Model (Table 2) #####################

for domain_name in "${TARGET_DOMAIN_NAMES[@]}"; do
  for seed in "42"; do
    run_model "${domain_name}" "${seed}" "evolve"
    run_model "${domain_name}" "${seed}" "greedy"
  done
done
