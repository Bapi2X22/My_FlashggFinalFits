#!/bin/bash
ulimit -s unlimited
set -e
cd /eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src
export SCRAM_ARCH=el9_amd64_gcc12
source /cvmfs/cms.cern.ch/cmsset_default.sh
eval `scramv1 runtime -sh`
cd /eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Datacard
export PYTHONPATH=$PYTHONPATH:/eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/tools:/eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Datacard/tools

python3 /eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Datacard/makeYields.py --cat CAT1 --procs auto --ext bdt-30-2024 --mass 30 --inputWSDirMap 2024=/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_WH_2024_HDNA_presel_latest_with_BDT_score/root/WH-2024M30/ws_WHM30Y2024/ --sigModelWSDir ./Models/signal --sigModelExt packaged_2024_M30_BDT_syst --bkgModelWSDir ./Models/background --bkgModelExt multipdf_AllData_125_13TeV  --mergeYears --skipCOWCorr --systWeightScheme accEff --doSystematics
