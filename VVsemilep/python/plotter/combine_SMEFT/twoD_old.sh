#!/bin/env bash
dateS="2026-02-06"


#eos_expected="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/"
#[ ! -d "${eos_expected}" ] && mkdir -p "${eos_expected}"
#cp ~/public/index.php ${eos_expected}/; 
#eos_2dscans="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/2Dscans_floatr/"
#[ ! -d "${eos_2dscans}" ] && mkdir -p "${eos_2dscans}"
#cp ~/public/index.php ${eos_2dscans}/; 

unblind="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/Unblinding/"

declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )

declare -A mixed=(    
    ["cHu_cW"]="cHu,cW" #modified
    #["cjj38_cjj31"]="cjj38,cjj31",
    ["cHj1_cW"]="cHj1,cW",
    ["cHj3_cHj1"]="cHj3,cHj1",
)
 

if  [[ "$1" == "smeft" ]]; then
    bin_name="WV_sm_lin_quad"

else
    declare -A ops=( ["Odd_c3w"]="Odd_c3w" ["Odd_cw"]="Odd_cw" ["cb"]="cb" ["cw"]="cw" ["c3w"]="c3w")
    declare -A mixed=(  ["c3w_cb"]="c3w,cb" ["c3w_cw"]="c3w,cw" ["cw_cb"]="cw,cb" ) #["Odd_c3w_Odd_cw"]="Odd_c3w,Odd_cw" ["cb_Odd_c3w"]="cb,Odd_c3w" ["cb_Odd_cw"]="cb,Odd_cw" )
    bin_name="WW_sm_lin_quad"
fi

cmd_more=" "
cmd_more_unb=" "
if [[ $# -gt 1 ]]; then
    cmd_more=" --unblind --blind-poi"
    cmd_more_unb=" --unblind "
else
    cmd_more=" "
    cmd_more_unb=" "
fi


for yr in  fullRun2 #2016 2017 2018 2016APV 2016combo #fullRun2 
do
    for op in  "${!mixed[@]}";
    do
	#python3 mergeCards.py ${yr} ${dateS} ${op}
	#removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	createJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt --binname ${bin_name}
	createCombineJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt
	#cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
	#python3 editDC_2D.py ${op} 2 ${dateS}
	cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
	createWS.py 2  
	runScans_expected_postfit.py 2 initial --metadata dc_${dateS}_onelep_${yr}${op}.json --freeze=""
	runScans_expected_postfit.py 2 scan  --metadata dc_${dateS}_onelep_${yr}${op}.json --freeze="" 
	mv higgsCombine.${op}*individual*MultiDimFit.mH125.root expected_postfit_r_MP//higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
	runScans.py 2 initial --metadata dc_${dateS}_onelep_${yr}${op}.json --unblind --freeze="" 
	runScans.py 2 scan  --metadata dc_${dateS}_onelep_${yr}${op}.json --unblind --freeze="" 
        mv higgsCombine.${op}*individual*MultiDimFit.mH125.root expected_postfit_r_MP/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root
	val="${mixed[$op]}"
	IFS=',' read -r xlabel ylabel <<< "$val"
	echo $val, $xlabel, $ylabel
	mkEFTScan.py expected_postfit_r/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root  -ml "Observed" -others expected_postfit_r//higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected"  -cms  -lumi 138 -maxNLL 5 -p k_$xlabel k_$ylabel -o ${unblind}/scan_${op}_${yr} -ff pdf png root -xlabel "$xlabel [TeV^{-2}]" -ylabel "$ylabel [TeV^{-2}]"

	#runPlots.py 2 --metadata dc_${dateS}_onelep_${yr}${op}.json
	#mv scan_* ${unblind}/
    done
done
				   
				    

#["cjj11_cjd8"]="cjj11,cjd8"           


#	    removeSyst.py --datacard dc_${dateS}_onelep_${yr}${op}.txt  --remove CMS_scale_j_EC2,CMS_scale_j_EC2_2016,CMS_scale_j_EC2_2016APV,CMS_scale_j_EC2_2018,CMS_scale_j_HF,CMS_scale_j_HF_2016,CMS_scale_j_HF_2016APV,CMS_scale_j_HF_2017,CMS_scale_j_HF_2018 --samples WV_sm,WV_quad_${op},WV_sm_lin_quad_${op}
#	convertEFTindices.py --datacard datacard.txt
	## following block for running scans
	#runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
	#runScans.py 1 initial	
 	#runImpacts.py --ncores=8 --metadata metadata.json 
 	#mv impacts_k_${op}.json ${eos}/impacts_${dateS}_k_${op}_${yr}.json
 	#mv impacts_k_${op}.pdf ${eos}/impacts_${dateS}_k_${op}_${yr}.pdf
	#rm higgsCombine*




#text2workspace.py datacard.txt -P HiggsAnalysis.AnalyticAnomalousCoupling.AnomalousCouplingEFTNegative_comb:analiticAnomalousCouplingEFTNegative_comb --PO reuseCompleteDatacards -o model_cju1_cHu.root --PO addToCompleteOperators=cju1,cHu --PO fileCombination=jsonComb.json --PO eftOperators=cju1,cHu --X-pack-asympows --optimize-simpdf-constraints=cms --X-optimizeMHDependency=fixed
#combine -M MultiDimFit model_cju1_cHu.root --saveWorkspace -n .initialFit_cju1_cHu   -t -1   --redefineSignalPOIs=k_cju1,k_cHu  -P k_cju1 -P k_cHu --setParameters=r=1,k_cju1=0,k_cHu=0  --freezeParameters r -v 0 -m 125 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND   --setParameterRanges=k_cju1=-1,1:k_cHu=-0.52,0.52

#combineTool.py higgsCombine.initialFit_cju1_cHu.MultiDimFit.mH125.root  -M MultiDimFit --algo grid  -m 125   -t -1  --snapshotName MultiDimFit --skipInitialFit --redefineSignalPOIs=k_cju1,k_cHu  -P k_cju1 -P k_cHu --setParameters=r=1,k_cju1=0,k_cHu=0 --setParameterRanges=k_cju1=-1,1:k_cHu=-0.52,0.52   --freezeParameters r -v 0 --points=500 --robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND     -n .cju1_cHu.individual
#makeBundle.py --datacard <dataacrd_you_used.txt> --output <name_of_output_folder_to_create>

#mkEFTScan.py /afs/cern.ch/user/a/anmehta/public/scans_obs_2d//higgsCombine.clj3_cjj18fullRun2.individual.MultiDimFit.mH125.root  -ml "Expected" -others /afs/cern.ch/user/a/anmehta/public/scans_obs_2d//higgsCombine.clj3_cjj18fullRun2.individual_unblind.MultiDimFit.mH125.root:2:2:"Observed"  -cms -preliminary -lumi 138   -maxNLL 20 -p k_clj3 k_cjj18  -o /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/scan_clj3_cjj18fullRun2 -ff pdf png root



#python3 test_2D_v1.py ~/public//afs/cern.ch/user/a/anmehta/public/scans_obs_2d//higgsCombine.cW_cHj3_unblind.individual.MultiDimFit.mH125.root  -ml "Observed" -others  ~/public//afs/cern.ch/user/a/anmehta/public/scans_obs_2d//higgsCombine.cW_cHj3.individual.MultiDimFit.mH125.root:2:1:"Expected" -cms  -lumi 138 -maxNLL 5 -p k_cW k_cHj3  -o /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/scan_cW_cHj3fullRun2  -ff pdf png root
