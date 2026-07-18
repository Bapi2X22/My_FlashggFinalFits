#!/bin/sh
ulimit -s unlimited
set -e
cd /eos/home-b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src
export SCRAM_ARCH=el9_amd64_gcc12
source /cvmfs/cms.cern.ch/cmsset_default.sh
eval `scramv1 runtime -sh`
cd /eos/user/b/bbapi/flashggNew/CMSSW_14_1_0_pre4/src/flashggFinalFit/Datacard/DataCards/HybridNewLimits

if [ $1 -eq 0 ]; then
  combine --LHCmode LHC-limits --setParameters MH=60 --freezeParameters MH --clsAcc 0.001 --rAbsAcc 0.001 --saveHybridResult --expectedFromGrid 0.975 -M HybridNew -m 60 -d ../Datacard_bdt_60_2024.txt -n .Test
fi

