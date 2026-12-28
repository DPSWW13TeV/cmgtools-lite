#dC=dc_2026-02-06_onelep_fullRun2cW_test.txt
#cp $dC  datacard.txt
#createJson.py --datacard datacard.txt   --binname WV_sm_lin_quad
#createCombineJson.py --datacard datacard.txt
#cp dc_2026-02-06_onelep_fullRun2cW_test.
#cp metadata.json test.json
#cp dc_2026-02-06_onelep_fullRun2cW_test.json metadata.json 
#createWS.py 1 quad --metadata metadata.json  --operators cW
#
#runScans.py 1  initial --metadata metadata.json --unblind --freeze=""
#runScans.py 1  scan  --metadata metadata.json --unblind --freeze=""
#runScans.py 1  scan  --metadata metadata.json  --stat --unblind --freeze=""
##
#combineTool.py higgsCombine.initialFit_cW.MultiDimFit.mH125.root  -M MultiDimFit --algo grid  -m 125    --snapshotName MultiDimFit --skipInitialFit --redefineSignalPOIs=k_cW  -P k_cW   --setParameterRanges=k_cW=-0.12,0.12   --freezeNuisanceGroups theory  -v 0 --points=200 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND -n .cW.individual.theory
##
#combineTool.py higgsCombine.initialFit_cW.MultiDimFit.mH125.root  -M MultiDimFit --algo grid  -m 125    --snapshotName MultiDimFit --skipInitialFit --redefineSignalPOIs=k_cW  -P k_cW   --setParameterRanges=k_cW=-0.12,0.12   --freezeNuisanceGroups expt  -v 0 --points=200 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND  -n .cW.individual.expt.-only

python3 mkEFTScan_GB_nllBKGDN.py higgsCombine.cW.individual.MultiDimFit.mH125.root -ml "Total" --others higgsCombine.cW.individual.theory.MultiDimFit.mH125.root:4:2:"Freeze theory" higgsCombine.cW_stat.individual.MultiDimFit.mH125.root:2:2:"Stat-only" -cms  -lumi 138  -p k_cW -ff pdf png root -o  /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/nll_split -breakdown theory,exp,stat -xlabel="c_{W}/#Lambda^{2} [TeV^{#minus2}]" -ylabel="#minus2 #Delta lnL" -maxNLL 7  #-preliminary

#cp /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/nll_split_pas.pdf  /afs/cern.ch/work/a/anmehta/public/WVAN_run2/SMP-25-001/figures/FIGURE_004.pdf
#plot1DScan.py --POI k_cW higgsCombine.cW.individual.MultiDimFit.mH125.root  --main-label "Total Uncertainty" --main-color 1 --others higgsCombine.cW.individual.theory.MultiDimFit.mH125.root:"Freeze Theory":30 higgsCombine.cW_stat.individual.MultiDimFit.mH125.root:"Stat-only":46  --logo CMS -o  part3_scan_v2 --breakdown theory,exp,stat
#mv part3_scan_v2* /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/


#python3 mkEFTScan_GB_nllBKGDN.py higgsCombine.cW.individual.MultiDimFit.mH125.root -ml "Total" -others higgsCombine.cW_stat.individual.MultiDimFit.mH125.root:46:2:"Stat.-only" higgsCombine.cW.individual.theory.MultiDimFit.mH125.root:9:2:"Freeze theory" higgsCombine.cW.individual.expt.MultiDimFit.mH125.root:30:2:"Freeze expt."  -cms  -lumi 138  -p k_cW -ff pdf png root -o  /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/nll_split -breakdown theory,expt,stat -xlabel="c_{W}/#Lambda^{2} [TeV^{#minus2}]"



#mv higgsCombine*individual.MultiDimFit.mH125.root stat.root
#runScans.py 1  scan  --metadata metadata.json  --unblind  --freezeGroups="theory" --freeze="" 
#mv higgsCombine*individual.MultiDimFit.mH125.root theory.root
#runScans.py 1  scan  --metadata metadata.json  --unblind  --freezeGroups="expt"  --freeze="" 
#mv higgsCombine*individual.MultiDimFit.mH125.root expt.root

#combine -M MultiDimFit datacard_part3.root -m 125 --freezeParameters MH -n .bestfit.with_syst --setParameterRanges r=0.5,2.5 --saveWorkspace
#combine -M MultiDimFit higgsCombine.bestfit.with_syst.MultiDimFit.mH125.root -m 125 --freezeParameters MH,allConstrainedNuisances -n .scan.with_syst.statonly_correct --algo grid --points 20 --setParameterRanges r=0.5,2.5 --snapshotName MultiDimFit
#combine -M MultiDimFit datacard_part3.root -m 125 --freezeParameters MH -n .bestfit.with_syst --setParameterRanges r=0.5,2.5 --saveWorkspace
#combine -M MultiDimFit higgsCombine.bestfit.with_syst.MultiDimFit.mH125.root -m 125 --freezeParameters MH --freezeNuisanceGroups theory -n .scan.with_syst.freezeTheory --algo grid --points 20 --setParameterRanges r=0.5,2.5 --snapshotName MultiDimFit
#scramv1 b -j2
#plot1DScan.py --POI k_cW all.root --main-label "Total Uncertainty" --main-color 1 --others theory.root:"Freeze Theory":4 stat.root:"Stat-only":2  --logo CMS -o  part3_scan_v2 --breakdown theory,exp,stat

#mkEFTScan.py  all.root -ml "Stat+Sys" -others stat.root:1:2:"Stat"  -cms -lumi 138 -p k_cW -o /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/breakdown -ff pdf png root
#HiggsAnalysis/CombinedLimit/scripts/plot1DScan.py

#mv part3_scan_v2* /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/



#combineTool.py higgsCombine.initialFit_cW.MultiDimFit.mH125.root  -M MultiDimFit --algo grid  -m 125    --snapshotName MultiDimFit --skipInitialFit --redefineSignalPOIs=k_cW  -P k_cW   --setParameterRanges=k_cW=-0.12,0.12  -v 0 --points=200 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND   -n .cW.individual.

#mv higgsCombine*individual.MultiDimFit.mH125.root all.root


#combineTool.py higgsCombine.initialFit_cW.MultiDimFit.mH125.root  -M MultiDimFit --algo grid  -m 125    --snapshotName MultiDimFit --skipInitialFit --redefineSignalPOIs=k_cW  -P k_cW   --setParameterRanges=k_cW=-0.12,0.12   --freezeParameters allConstrainedNuisances -v 0 --points=200 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND     -n .cW.individual

#mv higgsCombine*individual.MultiDimFit.mH125.root stat.root

#plot1DScan.py --POI k_cW higgsCombine.cW.individual.MultiDimFit.mH125.root  --main-label "Total Uncertainty" --main-color 1 --others higgsCombine.cW.individual.theory.MultiDimFit.mH125.root:"Freeze Theory":4 higgsCombine.cW_stat.individual.MultiDimFit.mH125.root:"Stat-only":2  --logo CMS -o  part3_scan_v2 --breakdown theory,exp,stat
#mv part3_scan_v2* /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/





