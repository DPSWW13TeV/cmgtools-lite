import os,sys
step= sys.argv[1]
run="exp" 
#CR=sys.argv[2]
useThis=" -t -1  " if run=="exp" else ""
date="2025-12-02"
dCard_str="dc_2026-10-01_onelep_2024_2025_incl"
#dCard_str="dc_%s_onelep_fullRun2_%sCR"%(date,CR)

tryThis="--setParameterRanges --cminFallbackAlgo Minuit,1:10 --setRobustFitStrategy 2" #
options = """ --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 \
--X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 \
--stepSize=0.005  --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND """

if step=="1":
    os.system(f"text2workspace.py  {dCard_str}.txt  -o  model_{dCard_str}.root ")
    os.system(f"combineTool.py -M Impacts -d  model_{dCard_str}.root -m 125  --doInitialFit --robustFit 1 {useThis} {options} ")
    os.system(f"combineTool.py -M Impacts --job-mode condor --sub-opts='+JobFlavour=\"longlunch\"\n+AccountingGroup = \"group_u_CMST3.all\"' -d model_{dCard_str}.root  -m 125 --doFits --robustFit 1 {useThis} --task-name jobs_{dCard_str}_{run}")

else:
    os.system(f"combineTool.py -M Impacts -d model_{dCard_str}.root -m 125  -o impacts_{dCard_str}_{run}.json")
    os.system(f"plotImpacts.py -i impacts_{dCard_str}_{run}.json -o {dCard_str}_{run}  --per-page 50 ")
    os.system(f"cp {dCard_str}_{run}.pdf /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/impacts/{dCard_str}_{run}.pdf")


