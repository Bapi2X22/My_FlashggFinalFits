#!/bin/bash

set -e

YEARS=("2024")
MASSES=(12 15 20 25 30 35 40 45 50 55 60)

BASE_DIR="/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_WH_2024_HDNA_presel_pho10/root"

for YEAR in "${YEARS[@]}"; do

  for M in "${MASSES[@]}"; do

    CONFIG="config_test_mine_2024.py"

    INPUT_ROOT="${BASE_DIR}/WH-${YEAR}M${M}/output_WHM${M}Y${YEAR}_M${M}_13p6TeV_amcatnlo_pythia8.root"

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



