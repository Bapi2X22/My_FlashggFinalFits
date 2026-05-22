#!/bin/bash


echo "========================================"
echo "Running M=15, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '15' \
  --inputWSDir 'outdir_dcb_2024_M15' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M15' \
  --outputExt 'packaged_2024_M15'

python3 RunPlotter.py \
  --procs 'WHM15Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M15' \
  --mass '15' \
  --MH '15' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=20, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '20' \
  --inputWSDir 'outdir_dcb_2024_M20' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M20' \
  --outputExt 'packaged_2024_M20'

python3 RunPlotter.py \
  --procs 'WHM20Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M20' \
  --mass '20' \
  --MH '20' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=30, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '30' \
  --inputWSDir 'outdir_dcb_2024_M30' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M30' \
  --outputExt 'packaged_2024_M30'

python3 RunPlotter.py \
  --procs 'WHM30Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M30' \
  --mass '30' \
  --MH '30' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=45, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '45' \
  --inputWSDir 'outdir_dcb_2024_M45' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M45' \
  --outputExt 'packaged_2024_M45'

python3 RunPlotter.py \
  --procs 'WHM45Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M45' \
  --mass '45' \
  --MH '45' \
  --nBins 240 \
  --doFWHM


echo "========================================"
echo "Running M=60, YEAR=2024"
echo "========================================"

python3 RunPackager.py \
  --massPoints '60' \
  --inputWSDir 'outdir_dcb_2024_M60' \
  --mergeYears \
  --year '2024' \
  --cats 'DiPho_pt' \
  --batch 'local' \
  --exts 'dcb_2024_M60' \
  --outputExt 'packaged_2024_M60'

python3 RunPlotter.py \
  --procs 'WHM60Y2024' \
  --years '2024' \
  --cats 'DiPho_pt' \
  --ext 'packaged_2024_M60' \
  --mass '60' \
  --MH '60' \
  --nBins 240 \
  --doFWHM

