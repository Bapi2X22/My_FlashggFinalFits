#!/bin/bash

set -e

YEARS=("2016" "2017" "2018")
MASSES=(20 25 30 35 40 45 50 55 60)

BASE_DIR="/eos/user/b/bbapi/My_Analysis/NTuples_bbgg/dr_ele_pho/root"

for YEAR in "${YEARS[@]}"; do

  # Map year → UL tag
  case ${YEAR} in
    2016) ULYEAR="16" ;;
    2017) ULYEAR="17" ;;
    2018) ULYEAR="18" ;;
    *) 
      echo "Unknown YEAR: ${YEAR}"
      exit 1
      ;;
  esac

  for M in "${MASSES[@]}"; do

    CONFIG="config_test_mine.py"

    INPUT_ROOT="${BASE_DIR}/WHM${M}-RunIISummer20UL${ULYEAR}NanoAODv2/output_WHM${M}Y${YEAR}_M${M}_13TeV_amcatnlo_pythia8.root"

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
      --year "${YEAR}"

  done
done

echo "All trees2ws jobs finished successfully"


