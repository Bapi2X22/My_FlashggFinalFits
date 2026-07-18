#!/bin/bash

SCRIPT="/eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/HiggsAnalysis/CombinedLimit/test/plotTestStatCLs.py"
MASS=(12 15 20 25 30 35 40 45 50 55 60)

QUANTILES=(
    "0.025"
    "0.160"
    "0.500"
    "0.840"
    "0.975"
)

for m in "${MASS[@]}"; do
    echo "=========================================="
    echo "Processing mass ${m}"
    echo "=========================================="

    for q in "${QUANTILES[@]}"; do
        echo "Processing quantile ${q}"

        python3 "$SCRIPT" \
            --input "../root_files/higgsCombine.Test.HybridNew.mH${m}.quant${q}.root" \
            --poi r \
            --val all \
            --mass "$m" \
            --expected \
            --quantileExpected "$q" \
            -o "test_stat_distributions.${m}.${q}.root"

        echo
    done

    echo
done

echo "Done!"
