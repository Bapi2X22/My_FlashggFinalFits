for M in 12 15 20 25 30 35 40 45 50 55 60; do
    hadd merged_HybridNew_${M}.root \
        higgsCombine.Test.HybridNew.mH${M}.quant*.root
done
