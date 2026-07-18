#!/usr/bin/env python3

masses = [12, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60]   # 20, 25, ..., 60
years  = ["2024"]

cats = "CAT1"
nbins = 480

out_sh = "run_all_2024_BDT.sh"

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
  --inputWSDir 'outdir_dcb_{year}_M{mass}_BDT' \\
  --mergeYears \\
  --year '{year}' \\
  --cats '{cats}' \\
  --batch 'local' \\
  --exts 'dcb_{year}_M{mass}_BDT' \\
  --outputExt 'packaged_{year}_M{mass}_BDT'

python3 RunPlotter.py \\
  --procs 'WHM{mass}Y{year}' \\
  --years '{year}' \\
  --cats '{cats}' \\
  --ext 'packaged_{year}_M{mass}_BDT' \\
  --mass '{mass}' \\
  --MH '{mass}' \\
  --nBins {nbins} \\
  --doFWHM

""")

print(f"Shell script written to: {out_sh}")

