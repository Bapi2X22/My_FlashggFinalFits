#!/usr/bin/env python3

masses = [15, 20, 30, 45, 60]   # 20, 25, ..., 60
years  = ["2024"]

cats = "DiPho_pt"
nbins = 240

out_sh = "run_all_2024_without_syst.sh"

with open(out_sh, "w") as f:
    f.write("#!/bin/bash\n\n")

    for year in years:
        for mass in masses:

            f.write(f"""
echo "========================================"
echo "Running M={mass}, YEAR={year}"
echo "========================================"

python3 RunPackager.py \\
  --massPoints '{mass}' \\
  --inputWSDir 'outdir_dcb_{year}_M{mass}_wsys' \\
  --mergeYears \\
  --year '{year}' \\
  --cats '{cats}' \\
  --batch 'local' \\
  --exts 'dcb_{year}_M{mass}_wsys' \\
  --outputExt 'packaged_{year}_M{mass}_wsys'

python3 RunPlotter.py \\
  --procs 'WHM{mass}Y{year}' \\
  --years '{year}' \\
  --cats '{cats}' \\
  --ext 'packaged_{year}_M{mass}_wsys' \\
  --mass '{mass}' \\
  --MH '{mass}' \\
  --nBins {nbins} \\
  --doFWHM

""")

print(f"Shell script written to: {out_sh}")

