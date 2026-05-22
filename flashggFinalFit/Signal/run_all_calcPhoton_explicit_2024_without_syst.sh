#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M15.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '15'"

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M20.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '20'"

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M30.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '30'"

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M45.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '45'"

python3 RunSignalScripts.py --inputConfig configs_2024_without_syst/config_test_2024_M60.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '60'"

