for M in 12 15 20 25 30 35 40 45 50 55 60; do
    python3 makeDatacard.py \
        --ext bdt-${M}-2024 \
        --years 2024 \
        --skipCOWCorr \
        --doSystematics \
        --doMCStatUncertainty \
        --saveDataFrame \
        --mass ${M} \
        --output Datacard_bdt_${M}_2024
done
