#!/usr/bin/env python3

masses = list(range(20, 65, 5))   # 20, 25, ..., 60
years  = ["2016", "2017", "2018"]

cats = "DiPho_pt"
nbins = 240

out_sh = "run_all.sh"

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
  --inputWSDir 'outdir_dcb_{year}_M{mass}' \\
  --mergeYears \\
  --year '{year}' \\
  --cats '{cats}' \\
  --batch 'local' \\
  --exts 'dcb_{year}_M{mass}' \\
  --outputExt 'packaged_{year}_M{mass}'

python3 RunPlotter.py \\
  --procs 'WHM{mass}Y{year}' \\
  --years '{year}' \\
  --cats '{cats}' \\
  --ext 'packaged_{year}_M{mass}' \\
  --mass '{mass}' \\
  --MH '{mass}' \\
  --nBins {nbins} \\
  --doFWHM

""")

print(f"Shell script written to: {out_sh}")

