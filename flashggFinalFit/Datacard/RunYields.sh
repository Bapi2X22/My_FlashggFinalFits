for M in 12 15 20 25 30 35 40 45 50 55 60; do
    python3 RunYields.py \
      --inputWSDirMap 2024=/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_WH_2024_HDNA_presel_latest_with_BDT_score/root/WH-2024M${M}/ws_WHM${M}Y2024/ \
      --mass ${M} \
      --cats CAT1 \
      --procs auto \
      --ext bdt-${M}-2024 \
      --sigModelExt packaged_2024_M${M}_BDT_syst \
      --skipCOWCorr \
      --doSystematics \
      --batch local \
      --mergeYears \
      --bkgModelExt multipdf_AllData_125_13TeV
done
