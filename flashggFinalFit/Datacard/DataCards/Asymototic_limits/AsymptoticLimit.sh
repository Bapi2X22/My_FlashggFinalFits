for M in 12 15 20 25 30 35 40 45 50 55 60; do
    combine -t -1 --run expected ../Datacard_bdt_${M}_2024.txt \
        -n .bdt_${M}_2024 \
        -m ${M} \
        --X-rtd REMOVE_CONSTANT_ZERO_POINT=1 \
        --cminDefaultMinimizerStrategy=0 \
        --cminDefaultMinimizerTolerance=0.0001 \
        --expectSignal=0 \
        --saveWorkspace
done
