#!/bin/bash

set -e

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/TTG1Jets-24SummerRun3/output_TTG1Jets_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "TTG1Jets" --year "2024"

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/TTto2L2Nu-24SummerRun3/output_TTto2L2Nu_13p6TeV_powheg.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "TTto2L2Nu" --year "2024"

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/TTtoLNu2Q-24SummerRun3/output_TTtoLNu2Q_13p6TeV_powheg.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "TTtoLNu2Q" --year "2024"

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/WGtoLNuG-24SummerRun3/output_WGtoLNuG_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "WGtoLNuG" --year "2024"

# python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/DYto2E10-24SummerRun3/output_DYto2E10_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "DYto2E10" --year "2024" --doSystematics

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/DYto2E50-24SummerRun3/output_DYto2E50_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "DYto2E50" --year "2024"

# python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/DYto2Mu10-24SummerRun3/output_DYto2Mu10_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "DYto2Mu10" --year "2024" --doSystematics

python3 trees2ws.py --inputConfig config_test_mine_2024_without_syst.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_pBDT_score_pho10/root/DYto2Mu50-24SummerRun3/output_DYto2Mu50_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 70 --productionMode "DYto2Mu50" --year "2024"
