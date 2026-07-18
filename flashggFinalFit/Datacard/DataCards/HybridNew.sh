# #!/bin/bash

# # Mass points
# MASSES=(
#     15
#     20
#     25
#     30
#     35
#     40
#     45
#     50
#     55
# )

# # Expected limit quantiles
# QUANTILES=(
#     0.025
#     0.160
#     0.500
#     0.840
#     0.975
# )

# for MASS in "${MASSES[@]}"; do

#     CARD="Datacard_bdt_${MASS}_2024.txt"

#     echo "#################################################"
#     echo "Running mass point: ${MASS} GeV"
#     echo "#################################################"

#     for q in "${QUANTILES[@]}"; do
#         echo "------------------------------------------"
#         echo "expectedFromGrid = ${q}"
#         echo "------------------------------------------"

#         combine "$CARD" \
#             -M HybridNew \
#             --LHCmode LHC-limits \
#             -m "$MASS" \
#             --setParameters MH="$MASS" \
#             --freezeParameters MH \
#             --clsAcc 0.001 \
#             --rAbsAcc 0.001 \
#             --saveHybridResult \
#             --expectedFromGrid="$q"

#         echo
#     done

# done


#!/bin/bash

MASSES=(15 20 25 30 35 40 45 50 55)
QUANTILES=(0.025 0.160 0.500 0.840 0.975)

for MASS in "${MASSES[@]}"; do
    CARD="Datacard_bdt_${MASS}_2024.txt"

    for Q in "${QUANTILES[@]}"; do

        combineTool.py \
            -M HybridNew \
            -d ../${CARD} \
            -m ${MASS} \
            --LHCmode LHC-limits \
            --setParameters MH=${MASS} \
            --freezeParameters MH \
            --clsAcc 0.001 \
            --rAbsAcc 0.001 \
            --saveHybridResult \
            --expectedFromGrid ${Q} \
            --job-mode condor \
            --task-name HybridNew_m${MASS}_q${Q//./} \
            --dry-run

    done
done
