#!/bin/sh
ulimit -s unlimited
set -e
cd /eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src
export SCRAM_ARCH=el9_amd64_gcc12
source /cvmfs/cms.cern.ch/cmsset_default.sh
eval `scramv1 runtime -sh`
cd /eos/user/b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Combine/Tanay_limit

if [ $1 -eq 0 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.0
fi
if [ $1 -eq 1 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.1
fi
if [ $1 -eq 2 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.2
fi
if [ $1 -eq 3 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.3
fi
if [ $1 -eq 4 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.4
fi
if [ $1 -eq 5 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.5
fi
if [ $1 -eq 6 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.6
fi
if [ $1 -eq 7 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.7
fi
if [ $1 -eq 8 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.8
fi
if [ $1 -eq 9 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 0.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.0.9
fi
if [ $1 -eq 10 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.0
fi
if [ $1 -eq 11 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.1
fi
if [ $1 -eq 12 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.2
fi
if [ $1 -eq 13 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.3
fi
if [ $1 -eq 14 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.4
fi
if [ $1 -eq 15 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.5
fi
if [ $1 -eq 16 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.6
fi
if [ $1 -eq 17 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.7
fi
if [ $1 -eq 18 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.8
fi
if [ $1 -eq 19 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 1.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.1.9
fi
if [ $1 -eq 20 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.0
fi
if [ $1 -eq 21 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.1
fi
if [ $1 -eq 22 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.2
fi
if [ $1 -eq 23 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.3
fi
if [ $1 -eq 24 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.4
fi
if [ $1 -eq 25 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.5
fi
if [ $1 -eq 26 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.6
fi
if [ $1 -eq 27 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.7
fi
if [ $1 -eq 28 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.8
fi
if [ $1 -eq 29 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 2.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.2.9
fi
if [ $1 -eq 30 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.0
fi
if [ $1 -eq 31 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.1
fi
if [ $1 -eq 32 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.2
fi
if [ $1 -eq 33 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.3
fi
if [ $1 -eq 34 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.4
fi
if [ $1 -eq 35 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.5
fi
if [ $1 -eq 36 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.6
fi
if [ $1 -eq 37 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.7
fi
if [ $1 -eq 38 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.8
fi
if [ $1 -eq 39 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 3.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.3.9
fi
if [ $1 -eq 40 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.0
fi
if [ $1 -eq 41 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.1
fi
if [ $1 -eq 42 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.2
fi
if [ $1 -eq 43 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.3
fi
if [ $1 -eq 44 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.4
fi
if [ $1 -eq 45 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.5
fi
if [ $1 -eq 46 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.6
fi
if [ $1 -eq 47 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.7
fi
if [ $1 -eq 48 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.8
fi
if [ $1 -eq 49 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 4.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.4.9
fi
if [ $1 -eq 50 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.0
fi
if [ $1 -eq 51 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.1
fi
if [ $1 -eq 52 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.2
fi
if [ $1 -eq 53 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.3
fi
if [ $1 -eq 54 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.4
fi
if [ $1 -eq 55 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.5
fi
if [ $1 -eq 56 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.6
fi
if [ $1 -eq 57 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.7
fi
if [ $1 -eq 58 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.8
fi
if [ $1 -eq 59 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 5.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.5.9
fi
if [ $1 -eq 60 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.0
fi
if [ $1 -eq 61 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.1
fi
if [ $1 -eq 62 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.2
fi
if [ $1 -eq 63 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.3
fi
if [ $1 -eq 64 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.4
fi
if [ $1 -eq 65 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.5
fi
if [ $1 -eq 66 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.6
fi
if [ $1 -eq 67 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.7
fi
if [ $1 -eq 68 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.8
fi
if [ $1 -eq 69 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 6.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.6.9
fi
if [ $1 -eq 70 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.0
fi
if [ $1 -eq 71 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.1
fi
if [ $1 -eq 72 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.2
fi
if [ $1 -eq 73 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.3
fi
if [ $1 -eq 74 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.4
fi
if [ $1 -eq 75 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.5
fi
if [ $1 -eq 76 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.6
fi
if [ $1 -eq 77 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.7
fi
if [ $1 -eq 78 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.8
fi
if [ $1 -eq 79 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 7.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.7.9
fi
if [ $1 -eq 80 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.0
fi
if [ $1 -eq 81 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.1
fi
if [ $1 -eq 82 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.2
fi
if [ $1 -eq 83 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.3
fi
if [ $1 -eq 84 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.4
fi
if [ $1 -eq 85 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.5
fi
if [ $1 -eq 86 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.6
fi
if [ $1 -eq 87 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.7
fi
if [ $1 -eq 88 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.8
fi
if [ $1 -eq 89 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 8.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.8.9
fi
if [ $1 -eq 90 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.0
fi
if [ $1 -eq 91 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.1 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.1
fi
if [ $1 -eq 92 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.2 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.2
fi
if [ $1 -eq 93 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.3 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.3
fi
if [ $1 -eq 94 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.4 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.4
fi
if [ $1 -eq 95 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.5 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.5
fi
if [ $1 -eq 96 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.6 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.6
fi
if [ $1 -eq 97 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.7 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.7
fi
if [ $1 -eq 98 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.8 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.8
fi
if [ $1 -eq 99 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 9.9 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.9.9
fi
if [ $1 -eq 100 ]; then
  combine --LHCmode LHC-limits --saveToys --saveHybridResult -T 10000 --clsAcc 0 --rAbsAcc 0 --freezeParameters MH -M HybridNew -m 125 --singlePoint 10.0 -d datacards/input/Datacard_bdt_60_2024.txt -n .Test.POINT.10.0
fi

