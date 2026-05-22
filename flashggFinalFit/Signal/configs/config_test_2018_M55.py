# Config file: options for signal fitting

_year = '2018'
_mass ='55'

signalScriptCfg = {
  
  # Setup
  'inputWSDir':'/eos/user/b/bbapi/My_Analysis/NTuples_bbgg/dr_ele_pho/root/WHM55-RunIISummer20UL18NanoAODv2/ws_WHM55Y2018/',
  'procs':'auto', # if auto: inferred automatically from filenames
  'cats':'auto', # if auto: inferred automatically from (0) workspace
#  'ext':'dcb_%s'%_year,
  'ext':'dcb_%s_M%s'%(_year, _mass),
  'analysis':'tutorial', # To specify which replacement dataset mapping (defined in ./python/replacementMap.py)
  'year':'2018', # Use 'combined' if merging all years: not recommended
  'massPoints':'55',

  #Photon shape systematics  
  'scales':'', # separate nuisance per year
  'scalesCorr':'', # correlated across years
  'scalesGlobal':'', # affect all processes equally, correlated across years
  'smears':'', # separate nuisance per year

  # Job submission options
  'batch':'local', # ['condor','SGE','IC','local']
  'queue':'espresso'
  #'batch':'condor', # ['condor','SGE','IC','local']
  #'queue':'espresso',

}

