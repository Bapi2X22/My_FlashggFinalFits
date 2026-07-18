#!/bin/bash


echo "========================================"
echo "Running M=12, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '12' \
  --inputWSDir 'outdir_dcb_2024_M12_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M12_BDT_pho10' \
  --outputExt 'packaged_2024_M12_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM12Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M12_BDT_pho10' \
  --mass '12' \
  --MH '12' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=15, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '15' \
  --inputWSDir 'outdir_dcb_2024_M15_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M15_BDT_pho10' \
  --outputExt 'packaged_2024_M15_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM15Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M15_BDT_pho10' \
  --mass '15' \
  --MH '15' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=20, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '20' \
  --inputWSDir 'outdir_dcb_2024_M20_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M20_BDT_pho10' \
  --outputExt 'packaged_2024_M20_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM20Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M20_BDT_pho10' \
  --mass '20' \
  --MH '20' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=25, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '25' \
  --inputWSDir 'outdir_dcb_2024_M25_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M25_BDT_pho10' \
  --outputExt 'packaged_2024_M25_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM25Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M25_BDT_pho10' \
  --mass '25' \
  --MH '25' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=30, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '30' \
  --inputWSDir 'outdir_dcb_2024_M30_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M30_BDT_pho10' \
  --outputExt 'packaged_2024_M30_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM30Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M30_BDT_pho10' \
  --mass '30' \
  --MH '30' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=35, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '35' \
  --inputWSDir 'outdir_dcb_2024_M35_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M35_BDT_pho10' \
  --outputExt 'packaged_2024_M35_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM35Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M35_BDT_pho10' \
  --mass '35' \
  --MH '35' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=40, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '40' \
  --inputWSDir 'outdir_dcb_2024_M40_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M40_BDT_pho10' \
  --outputExt 'packaged_2024_M40_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM40Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M40_BDT_pho10' \
  --mass '40' \
  --MH '40' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=45, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '45' \
  --inputWSDir 'outdir_dcb_2024_M45_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M45_BDT_pho10' \
  --outputExt 'packaged_2024_M45_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM45Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M45_BDT_pho10' \
  --mass '45' \
  --MH '45' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=50, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '50' \
  --inputWSDir 'outdir_dcb_2024_M50_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M50_BDT_pho10' \
  --outputExt 'packaged_2024_M50_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM50Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M50_BDT_pho10' \
  --mass '50' \
  --MH '50' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=55, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '55' \
  --inputWSDir 'outdir_dcb_2024_M55_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M55_BDT_pho10' \
  --outputExt 'packaged_2024_M55_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM55Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M55_BDT_pho10' \
  --mass '55' \
  --MH '55' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=60, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '60' \
  --inputWSDir 'outdir_dcb_2024_M60_BDT_pho10' \
  --mergeYears \
  --year '2024' \
  --cats 'CAT1' \
  --batch 'local' \
  --exts 'dcb_2024_M60_BDT_pho10' \
  --outputExt 'packaged_2024_M60_BDT_pho10'

python3 RunPlotter.py \
  --procs 'WHM60Y2024' \
  --years '2024' \
  --cats 'CAT1' \
  --ext 'packaged_2024_M60_BDT_pho10' \
  --mass '60' \
  --MH '60' \
  --nBins 240 \
  --doFWHM
