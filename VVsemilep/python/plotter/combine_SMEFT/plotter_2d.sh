#!/bin/env bash
dateS="2026-02-06"


#eos_expected="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/"
#[ ! -d "${eos_expected}" ] && mkdir -p "${eos_expected}"
#cp ~/public/index.php ${eos_expected}/; 
#eos_2dscans="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/2Dscans_floatr/"
#[ ! -d "${eos_2dscans}" ] && mkdir -p "${eos_2dscans}"
#cp ~/public/index.php ${eos_2dscans}/; 

unblind="/eos/user/a/anmehta/www/VVsemilep/paper/" #/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/Unblinding/paper/"

declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )

declare -A mixed=(
    ["cjj38_cjj31"]="cjj38,cjj31"
    #["cHj1_cW"]="cHj1,cW"
    #["cHj3_cHj1"]="cHj3,cHj1"
    #["cHj3_cW"]="cHj3,cW"
)

declare -A vals=(
    ["cjj38_cjj31"]="0.4,0.4"
    ["cHj1_cW"]="0.2,0.15"
    ["cHj3_cHj1"]="0.15,0.2"
    ["cHj3_cW"]="0.15,0.15"
    ["cw_cb"]="2.4,10"
    ["c3w_cb"]="1.5,10"
    ["c3w_cw"]="1.5,3.1"
)

declare -A nice_names=(["cjj38_cjj31"]="c_{qq}^{3,8}-c_{qq}^{3,1}" ["cHj1_cW"]="c_{Hq}^{1}-c_{W}"  ["cHj3_cHj1"]="c_{Hq}^{3}-c_{Hq}^{1}" ["cHj3_cW"]="c_{Hq}^{3}-c_{W}")

if  [[ "$1" == "smeft" ]]; then
    bin_name="WV_sm_lin_quad"
    

else
    declare -A mixed=(["cw_cb"]="cw,cb" ["c3w_cb"]="c3w,cb" ["c3w_cw"]="c3w,cw" ) #["Odd_c3w_Odd_cw"]="Odd_c3w,Odd_cw" ["cb_Odd_c3w"]="cb,Odd_c3w" ["cb_Odd_cw"]="cb,Odd_cw" )
    declare -A nice_names=(  ["c3w_cb"]="c_{WWW}^{HISZ}-c_{B}^{HISZ}" ["cw_cb"]="c_{W}^{HISZ}-c_{B}^{HISZ}" ["c3w_cw"]="c_{WWW}^{HISZ}-c_{W}^{HISZ}")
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
    for op in "${!mixed[@]}";
    do
	echo $op
	val="${mixed[$op]}"
	IFS=',' read -r xlabel ylabel <<< "$val"
        echo $val, $xlabel, $ylabel
	echo $op
	Val="${nice_names[$op]}"
	IFS='-' read -r Xlabel Ylabel <<< "$Val"
	echo $val, $xlabel, $ylabel
	#mkEFTScan.py expected_postfit_r/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root  -ml "Observed" -others expected_postfit_r//higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected"  -cms  -lumi 138 -maxNLL 5 -p k_$xlabel k_$ylabel -o ~/public/scans_obs_2d/scan_${op}_${yr}_mkeftscan -ff pdf png root -xlabel "$xlabel [TeV^{-2}]" -ylabel "$ylabel [TeV^{-2}]"
	#cp  expected_postfit_r/higgsCombine.${op}${yr}.individual*  2D_scans/
	xy="${vals[$op]}"
	IFS=',' read -r xval yval <<< "${vals[$op]}"
	echo $xval, $yval
	python3 test_2D_v1.py   expected_postfit_r_MP/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root  -ml "Observed" -others  expected_postfit_r_MP/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected"  -cms  -lumi 138 -maxNLL 10 -p k_${xlabel} k_${ylabel}  -o ${unblind}/scan_${op}_fullRun2  -ff pdf png root -xlabel $Xlabel -ylabel $Ylabel  -hRx $xval -hRy $yval

	#-hR 0.1 # 0.4 for jj38 -others  expected_postfit_r/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected"
	#cp  ~/public/scans_obs_2d//higgsCombine.${op}${yr}.individual* 2D_scans/
	#python3 test_2D_v1.py   ~/public/scans_obs_2d//higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root  -ml "Observed" -others  ~/public/scans_obs_2d//higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected"  -cms  -lumi 138 -maxNLL 10 -p k_${xlabel} k_${ylabel}  -o ${unblind}/scan_${op}_fullRun2  -ff pdf png root -xlabel $Xlabel -ylabel $Ylabel  -hRx 0.135 -hRy 0.15 # 0.4 for jj38 -others  expected_postfit_r/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root:2:1:"Expected" 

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
