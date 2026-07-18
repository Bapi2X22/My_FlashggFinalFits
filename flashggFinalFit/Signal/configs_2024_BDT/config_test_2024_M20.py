# Config file: options for signal fitting

_year = '2024'
_mass ='20'

signalScriptCfg = {
  
  # Setup
  'inputWSDir':'/eos/user/b/bbapi/My_Analysis/2024_efficiency_study/NTuples_WH_2024_HDNA_presel_latest_with_BDT_score/root/WH-2024M20/ws_WHM20Y2024/',
  'procs':'auto', # if auto: inferred automatically from filenames
  'cats':'auto', # if auto: inferred automatically from (0) workspace
  'ext':'dcb_%s_M%s_BDT_Br'%(_year, _mass),
  'analysis':'tutorial', # To specify which replacement dataset mapping (defined in ./python/replacementMap.py)
  'year':'2024', # Use 'combined' if merging all years: not recommended
  'massPoints':'20',

  # #Photon shape systematics  
  # 'scales':'', # separate nuisance per year
  # 'scalesCorr':'', # correlated across years
  # 'scalesGlobal':'', # affect all processes equally, correlated across years
  # 'smears':'', # separate nuisance per year

  'scales':'ScaleEBZmmg,ScaleEEZmmg,FNUF,Material' , # separate nuisance per year
  'scalesCorr':'', # correlated across years
  'scalesGlobal':'NonLinearity,Geant4', # affect all processes equally, correlated across years
  'smears':'Smearing' , # separate nuisance per year

  # Job submission options
  'batch':'local', # ['condor','SGE','IC','local']
  'queue':'espresso'
  #'batch':'condor', # ['condor','SGE','IC','local']
  #'queue':'espresso',

}

