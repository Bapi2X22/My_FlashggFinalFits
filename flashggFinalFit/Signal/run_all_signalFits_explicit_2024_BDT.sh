#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M12.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 10 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '12'"> signalFit_2024_M12.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M15.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 10 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '15'"> signalFit_2024_M15.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M20.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '20'"> signalFit_2024_M20.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M25.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '25'"> signalFit_2024_M25.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M30.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '30'"> signalFit_2024_M30.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M35.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '35'"> signalFit_2024_M35.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M40.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '40'"> signalFit_2024_M40.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M45.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '45'"> signalFit_2024_M45.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M50.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '50'"> signalFit_2024_M50.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M55.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '55'"> signalFit_2024_M55.txt

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M60.py --mode 'signalFit' --modeOpts "--doPlots --skipVertexScenarioSplit --replacementThreshold 200 --nBins 240 --errorType Poisson --MHLow 10 --MHHigh 70 --MHNominal '60'"> signalFit_2024_M60.txt

