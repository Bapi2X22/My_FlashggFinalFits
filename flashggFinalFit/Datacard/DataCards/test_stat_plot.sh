#!/bin/bash

SCRIPT="/eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/HiggsAnalysis/CombinedLimit/test/plotTestStatCLs.py"
MASS=50

QUANTILES=(
    "0.025"
    "0.160"
    "0.500"
    "0.840"
    "0.975"
)

for q in "${QUANTILES[@]}"; do
    echo "=========================================="
    echo "Processing quantile ${q}"
    echo "=========================================="

    python3 "$SCRIPT" \
        --input "higgsCombineTest.HybridNew.mH50.quant${q}.root" \
        --poi r \
        --val all \
        --mass "$MASS" \
        -o "test_stat_distributions.${q}.root"

    echo
done

echo "Done!"
