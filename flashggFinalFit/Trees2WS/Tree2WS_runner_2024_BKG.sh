#!/bin/bash

set -e

python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_final_good_selections/root/TTG1Jets-24SummerRun3/output_TTG1Jets_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 80 --productionMode "TTG1Jets" --year "2024" --doSystematics

python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_final_good_selections/root/TTto2L2Nu-24SummerRun3/output_TTto2L2Nu_13p6TeV_powheg.root --varNomi "45" --varStart 10 --varEnd 80 --productionMode "TTto2L2Nu" --year "2024" --doSystematics

python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_final_good_selections/root/TTtoLNu2Q-24SummerRun3/output_TTtoLNu2Q_13p6TeV_powheg.root --varNomi "45" --varStart 10 --varEnd 80 --productionMode "TTtoLNu2Q" --year "2024" --doSystematics

python3 trees2ws.py --inputConfig config_test_mine_2024.py --inputTreeFile /eos/user/b/bbapi/My_Analysis/2024_efficiency_study/Backgrounds/NTuples_BKG_2024_HDNA_presel_final_good_selections/root/WGtoLNuG-24SummerRun3/output_WGtoLNuG_13p6TeV_amcatnlo_pythia8.root --varNomi "45" --varStart 10 --varEnd 80 --productionMode "WGtoLNuG" --year "2024" --doSystematics
