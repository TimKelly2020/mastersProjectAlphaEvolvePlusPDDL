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

if [[ -z "${OPENAI_API_KEY}" ]]; then
  echo "Missing OPENAI_API_KEY. Export your DeepSeek key first, for example:"
  echo "  export OPENAI_API_KEY='your_key_here'"
  echo "  export OPENAI_BASE_URL='https://api.deepseek.com'"
  exit 1
fi

# Ensure the openevolve package is importable
export PYTHONPATH="${PYTHONPATH}:$(pwd)/openevolve"

# Disable W&B uploads so runs are stored locally (no remote logging)
WANDB_MODE="disabled"
export WANDB_MODE 

MODEL_NAME="${MODEL_NAME:-deepseek-v4-pro}"
TIME_LIMIT_SECONDS=7200 # 120 minutes

# Which data subdirectory holds the *target* domains:
#   'domains'     -> llm_pddl_planning/data/domains       (classic benchmarks)
#   'ood_domains' -> llm_pddl_planning/data/ood_domains   (OOD set, default)
#   (canonical_countable always uses connectR_Project regardless of this)
TARGET_DATA_DIR="${TARGET_DATA_DIR:-ood_domains}"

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

# Domains available under llm_pddl_planning/data/domains (classic benchmarks).
# Use these together with:  TARGET_DATA_DIR=domains bash reproduce.sh
# All of the below have domain.nl; those with a predicate_descriptor.py are
# marked "desc". Domains with NO descriptor still run but produce less
# readable random-walk feedback.
DOMAINS_DATA_DOMAINS=(
  "grippers"            # desc
  "blocksworld"         # desc
  "barman"              # desc
  "driverlog"           # desc
  "floortile"           # desc
  "hiking-agl14-strips" # desc
  "movie"               # desc
  "satellite"           # desc
  "storage"             # desc
  "termes"              # desc
  # "blocks"            # no domain.nl (data not prepared)
  # "logistics00"       # no predicate_descriptor.py
  # "mprime"            # no predicate_descriptor.py
  # "openstacks"        # no predicate_descriptor.py
  # "parking-opt11-strips" # no predicate_descriptor.py
  # "scanalyzer-08-strips" # no predicate_descriptor.py
  # "trucks"            # no predicate_descriptor.py
  # "zenotravel"        # no predicate_descriptor.py
)

DOMAINS=(
  # "barman"
  # "childsnack-opt14-strips"
  # # "depot" # removed becuase there is no predicate dictionary
  # "driverlog"
  # "floortile"
  # "grippers-ood"
  # "hiking-agl14-strips"
  # "logistics00"
  # # "miconic" # removed since data is not prepared properly
  # "movie"
  # "mprime" 
  # "openstacks"
  # "parking-opt11-strips" 
  # # "rovers" # removed since data is not prepared properly
  # "satellite"  
  # "scanalyzer-08-strips" 
  # "storage" 
  # "termes" 
  # "trucks" 
  # "zenotravel"
  # "abyssal_expedition"
  # "alchemy_workshop" 
  # "arcade_questnight"
  # "archive_stacks" # fixed
  # # "aviary_perches" # numerical fluents are not supported
  # "beaver_damworks" 
  # "concert_production" # fixed
  # "deep_sea_lift"
  # # "dragon_transit" # WSL memory error
  # "evacuation_convoy"
  # # "forge_conveyor" # numerical fluents are not supported
  # # "garden_plots" # numerical fluents are not supported
  # "harbor_barges" # fixed
  # "hospital_nutrition" # fixed
  # "library_stacks" # fixed
  # "mounted_couriers" # fixed
  # "museum_vaults" # fixed
  # "mythic_relics" # fixed
  # "octopus_reefs" # fixed
  # "octopus_reefs_prepared" # fixed
  # "runic_synthesis" # fixed
  # "submarine_drydock" # fixed
  # "weather_balloons" # fixed
  'canonical_countable'
)

# If TARGET_DATA_DIR=domains, run the classic-benchmark list by default
# (unless DOMAINS was already overridden in the environment).
if [[ "${TARGET_DATA_DIR}" == "domains" && -z "${DOMAINS_OVERRIDDEN:-}" ]]; then
  DOMAINS=("${DOMAINS_DATA_DOMAINS[@]}")
fi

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

for domain_name in "${DOMAINS[@]}"; do
  for seed in "42"; do
    run_model "${domain_name}" "${seed}" "evolve"
    run_model "${domain_name}" "${seed}" "greedy"
  done
done
