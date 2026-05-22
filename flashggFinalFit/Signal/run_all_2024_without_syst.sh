#!/bin/bash


echo "========================================"
echo "Running M=15, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '15' \
  --inputWSDir 'outdir_dcb_2024_M15_wsys' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M15_wsys' \
  --outputExt 'packaged_2024_M15_wsys'

python3 RunPlotter.py \
  --procs 'WHM15Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M15_wsys' \
  --mass '15' \
  --MH '15' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=20, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '20' \
  --inputWSDir 'outdir_dcb_2024_M20_wsys' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M20_wsys' \
  --outputExt 'packaged_2024_M20_wsys'

python3 RunPlotter.py \
  --procs 'WHM20Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M20_wsys' \
  --mass '20' \
  --MH '20' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=30, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '30' \
  --inputWSDir 'outdir_dcb_2024_M30_wsys' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M30_wsys' \
  --outputExt 'packaged_2024_M30_wsys'

python3 RunPlotter.py \
  --procs 'WHM30Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M30_wsys' \
  --mass '30' \
  --MH '30' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=45, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '45' \
  --inputWSDir 'outdir_dcb_2024_M45_wsys' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M45_wsys' \
  --outputExt 'packaged_2024_M45_wsys'

python3 RunPlotter.py \
  --procs 'WHM45Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M45_wsys' \
  --mass '45' \
  --MH '45' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=60, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '60' \
  --inputWSDir 'outdir_dcb_2024_M60_wsys' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M60_wsys' \
  --outputExt 'packaged_2024_M60_wsys'

python3 RunPlotter.py \
  --procs 'WHM60Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M60_wsys' \
  --mass '60' \
  --MH '60' \
  --nBins 240 \
  --doFWHM

