#!/bin/bash

set -e

YEARS=("2024")
MASSES=(15 20 30 45 60)

BASE_DIR="/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_bbgg_2024_latest_old_presel/root"

for YEAR in "${YEARS[@]}"; do

  for M in "${MASSES[@]}"; do

    CONFIG="config_test_mine_2024.py"

    INPUT_ROOT="${BASE_DIR}/WH-${YEAR}M${M}/diphoton/output_WHM${M}Y${YEAR}_M${M}_13p6TeV_amcatnlo_pythia8.root"

    PROD_MODE="WHM${M}Y${YEAR}"

    echo "=============================================="
    echo "Running: YEAR=${YEAR}, MASS=${M}"
    echo "Config : ${CONFIG}"
    echo "Input  : ${INPUT_ROOT}"
    echo "=============================================="

    python3 trees2ws.py \
      --inputConfig "${CONFIG}" \
      --inputTreeFile "${INPUT_ROOT}" \
      --inputMass "${M}" \
      --varNomi "${M}" \
      --varStart 10 \
      --varEnd 70 \
      --productionMode "${PROD_MODE}" \
      --year "${YEAR}" \
      --doSystematics

  done
done

echo "All trees2ws jobs finished successfully"


