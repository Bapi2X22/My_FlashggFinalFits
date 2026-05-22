#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M15.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '15' --MHLow 10 --MHHigh 70 --MHNominal 15" > fTest_2024_M15.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M20.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '20' --MHLow 10 --MHHigh 70 --MHNominal 20" > fTest_2024_M20.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M30.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '30' --MHLow 10 --MHHigh 70 --MHNominal 30" > fTest_2024_M30.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M45.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '45' --MHLow 10 --MHHigh 70 --MHNominal 45" > fTest_2024_M45.txt

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M60.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '60' --MHLow 10 --MHHigh 70 --MHNominal 60" > fTest_2024_M60.txt

