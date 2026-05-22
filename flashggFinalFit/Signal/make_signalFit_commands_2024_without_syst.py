years = ["2024"]
masses = [15, 20, 30, 45, 60]

outfile = "run_all_signalFits_explicit_2024_without_syst.sh"

with open(outfile, "w") as f:
    f.write("#!/bin/bash\n\n")
    f.write("set -e\n\n")

    for year in years:
        for m in masses:
            f.write(
                f"python3 RunSignalScripts.py "
                f"--inputConfig configs_2024_without_syst/config_test_{year}_M{m}.py "
                f"--mode 'signalFit' "
                f"--modeOpts \"--doPlots --skipVertexScenarioSplit "
                f"--replacementThreshold 200 "
                f"--nBins 240 --errorType Poisson "
                f"--MHLow 10 --MHHigh 70 --MHNominal '{m}'\""
                f"> signalFit_{year}_M{m}.txt\n\n"
            )

print(f"Created {outfile}")

