#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M15.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '15'"> signalFit_2024_M15.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M20.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '20'"> signalFit_2024_M20.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M30.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '30'"> signalFit_2024_M30.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M45.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '45'"> signalFit_2024_M45.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M60.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '60'"> signalFit_2024_M60.txt

