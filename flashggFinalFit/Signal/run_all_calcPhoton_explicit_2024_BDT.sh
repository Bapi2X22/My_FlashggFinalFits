#!/bin/bash

set -e

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M12.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '12'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M15.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '15'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M20.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '20'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M25.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '25'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M30.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '30'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M35.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '35'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M40.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '40'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M45.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '45'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M50.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '50'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M55.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '55'"

python3 RunSignalScripts.py --inputConfig configs_2024_BDT_pho10/config_test_2024_M60.py --mode 'calcPhotonSyst' --modeOpts "--nBins 240 --massPoint '60'"

