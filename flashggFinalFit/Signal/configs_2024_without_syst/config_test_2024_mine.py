# Config file: options for signal fitting

_year = '2024'
_mass = '15'

signalScriptCfg = {
  
  # Setup
  'inputWSDir':'/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_bbgg_2024_without_syst/root/WH-2024M15/diphoton/ws_WHM15Y2024',
  'procs':'auto', # if auto: inferred automatically from filenames
  'cats':'auto', # if auto: inferred automatically from (0) workspace
  'ext':'dcb_%s_M%s_wsys'%(_year, _mass),
  'analysis':'tutorial', # To specify which replacement dataset mapping (defined in ./python/replacementMap.py)
  'year':'%s'%_year, # Use 'combined' if merging all years: not recommended
  'massPoints':'15',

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

