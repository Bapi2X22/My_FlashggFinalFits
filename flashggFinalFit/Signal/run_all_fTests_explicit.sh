#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M20.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '20' --MHLow 10 --MHHigh 70 --MHNominal 20" > fTest_2016_M20.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M25.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '25' --MHLow 10 --MHHigh 70 --MHNominal 25" > fTest_2016_M25.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M30.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '30' --MHLow 10 --MHHigh 70 --MHNominal 30" > fTest_2016_M30.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M35.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '35' --MHLow 10 --MHHigh 70 --MHNominal 35" > fTest_2016_M35.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M40.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '40' --MHLow 10 --MHHigh 70 --MHNominal 40" > fTest_2016_M40.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M45.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '45' --MHLow 10 --MHHigh 70 --MHNominal 45" > fTest_2016_M45.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M50.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '50' --MHLow 10 --MHHigh 70 --MHNominal 50" > fTest_2016_M50.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M55.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '55' --MHLow 10 --MHHigh 70 --MHNominal 55" > fTest_2016_M55.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2016_M60.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '60' --MHLow 10 --MHHigh 70 --MHNominal 60" > fTest_2016_M60.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M20.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '20' --MHLow 10 --MHHigh 70 --MHNominal 20" > fTest_2017_M20.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M25.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '25' --MHLow 10 --MHHigh 70 --MHNominal 25" > fTest_2017_M25.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M30.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '30' --MHLow 10 --MHHigh 70 --MHNominal 30" > fTest_2017_M30.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M35.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '35' --MHLow 10 --MHHigh 70 --MHNominal 35" > fTest_2017_M35.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M40.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '40' --MHLow 10 --MHHigh 70 --MHNominal 40" > fTest_2017_M40.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M45.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '45' --MHLow 10 --MHHigh 70 --MHNominal 45" > fTest_2017_M45.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M50.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '50' --MHLow 10 --MHHigh 70 --MHNominal 50" > fTest_2017_M50.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M55.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '55' --MHLow 10 --MHHigh 70 --MHNominal 55" > fTest_2017_M55.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2017_M60.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '60' --MHLow 10 --MHHigh 70 --MHNominal 60" > fTest_2017_M60.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M20.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '20' --MHLow 10 --MHHigh 70 --MHNominal 20" > fTest_2018_M20.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M25.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '25' --MHLow 10 --MHHigh 70 --MHNominal 25" > fTest_2018_M25.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M30.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '30' --MHLow 10 --MHHigh 70 --MHNominal 30" > fTest_2018_M30.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M35.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '35' --MHLow 10 --MHHigh 70 --MHNominal 35" > fTest_2018_M35.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M40.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '40' --MHLow 10 --MHHigh 70 --MHNominal 40" > fTest_2018_M40.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M45.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '45' --MHLow 10 --MHHigh 70 --MHNominal 45" > fTest_2018_M45.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M50.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '50' --MHLow 10 --MHHigh 70 --MHNominal 50" > fTest_2018_M50.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M55.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '55' --MHLow 10 --MHHigh 70 --MHNominal 55" > fTest_2018_M55.txt

python3 RunSignalScripts.py --inputConfig configs/config_test_2018_M60.py --mode 'fTest' --modeOpts "--doPlots --nBins 240 --skipWV --skipWVsplit --errorType Poisson --mass '60' --MHLow 10 --MHHigh 70 --MHNominal 60" > fTest_2018_M60.txt

