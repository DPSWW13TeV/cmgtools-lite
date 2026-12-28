#!/bin/env bash
#dateS="2026-02-06"

dateS="2026-02-06"
eos="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/"
[ ! -d "${eos}" ] && mkdir -p "${eos}"
cp ~/public/index.php ${eos}/; 

eos_expected="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/expected_postfit_r/"
unblind="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/Unblinding/"
[ ! -d "${eos_expected}" ] && mkdir -p "${eos_expected}"
cp ~/public/index.php ${eos_expected}/; 
[ ! -d "${unblind}" ] && mkdir -p "${unblind}"
cp ~/public/index.php ${unblind}/; 
declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )
#to_drop=cll1,cHWB,cld,



if  [[ "$2" == "smeft" ]]; then
    bin_name="WV_sm_lin_quad"
    declare -A ops=( ["cHWB"]="cHWB" ["cHWBtil"]="cHWBtil"  ["cHu"]="cHu" ["cHj3"]="cHj3"  ["cHj1"]="cHj1"  ["cHd"]="cHd" ["cWtil"]="cWtil"  ["clj3"]="clj3" ["cW"]="cW"  ["clj1"]="clj1" ["cjj38"]="cjj38" ["cjd1"]="cjd1" ["cld"]="cld"  ["clu"]="clu" ["cjj31"]="cjj31" ["cjj18"]="cjj18" ["cjj11"]="cjj11" ["cju1"]="cju1")

    #declare -A ops=(["clj3"]="clj3" ["cWtil"]="cWtil" ["cHd"]="cHd" ["cjd1"]="cjd1" ["clj1"]="clj1" ["cld"]="cld")
else
    declare -A ops=( ["c3w"]="c3w" ["cw"]="cw" ["Odd_c3w"]="Odd_c3w" ["cb"]="cb" ["Odd_cw"]="Odd_cw" )
    declare -A Mops=( ["cw_cb"]="cw\,cb"  ["c3w_cw"]="c3w\,cw"  ["c3w_cb"]="c3w\,cb" ) #["Odd_c3w_Odd_cw"]="Odd_c3w\,Odd_cw" ["cb_Odd_c3w"]="cb\,Odd_c3w" ["cb_Odd_cw"]="cb\,Odd_cw" ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb" )
    bin_name="WW_sm_lin_quad"
fi
cmd_more=" "
cmd_more_unb=" "
impacts_dir=""
if [[ $# -gt 2 ]]; then
    cmd_more=" --unblind " #--blind-poi"
    cmd_more_unb="  --unblind"
    impacts_dir=${unblind}
else
    cmd_more=" "
    cmd_more_unb=" "
    impacts_dir=${eos_expected}
fi





for yr in fullRun2 #2016 2016APV 2017 2018 2016combo #
do
    for op in  "${!ops[@]}";
    do
	#rm metadata.json
	#rm datacard.txt
	#python3 mergeCards.py ${yr} ${dateS} ${op}
	#removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	#cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
 	#createJson.py --datacard datacard.txt   --binname ${bin_name}
 	#createCombineJson.py --datacard datacard.txt
	#cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
	case ${1} in
	    scans)
		python3 editDC.py ${op} ${yr} ${dateS}  #no editing for the impacts
		cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
		##expected nLL  scans	
		createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
		runScans.py 1  initial --metadata metadata.json --freeze="" #--verbose 3 
		runScans.py 1  scan  --metadata metadata.json --freeze="" #--verbose 3 
		runScans.py 1  scan  --metadata metadata.json   --stat --freeze="" #--verbose 3
		mv higgsCombine.${op}_stat.individual.MultiDimFit.mH125.root expected_postfit_r/higgsCombine.${op}${yr}.individual_stat.MultiDimFit.mH125.root
 		mv higgsCombine.${op}.individual.MultiDimFit.mH125.root expected_postfit_r/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
		mkEFTScan.py expected_postfit_r/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Stat+Sys" -others expected_postfit_r/higgsCombine.${op}${yr}.individual_stat.MultiDimFit.mH125.root:2:2:"Stat" -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos_expected}/${op}_${yr}_${dateS}_split -ff pdf png root
	   
		;;

	    scansObs)		
		python3 editDC.py ${op} ${yr} ${dateS} 
		cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
		#expected nLL  scans	
		createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
		runScans.py 1  initial --metadata metadata.json --freeze=""  
		runScans.py 1  scan  --metadata metadata.json --freeze=""
		mv higgsCombine.${op}.individual.MultiDimFit.mH125.root scans_obs/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
		runScans.py 1  initial --metadata metadata.json --unblind --freeze="" 
		runScans.py 1  scan  --metadata metadata.json --unblind --freeze=""   
		mv higgsCombine.${op}.individual*MultiDimFit.mH125.root scans_obs/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root
		python3 mkEFTScan_test.py scans_obs/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Expected" -others scans_obs/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root:2:2:"Observed" -cms  -lumi ${lumis[${yr}]} -p k_${op} -o ${unblind}/${op}_${yr}_${dateS}_split -ff pdf png root -xlabel ${op} -maxNLL 20 
		#python3 mkEFTScan_v1.py scans_obs/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Expected" -others scans_obs/higgsCombine.${op}${yr}.individual_unblind.MultiDimFit.mH125.root:2:2:"Observed" -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${unblind}/${op}_${yr}_${dateS}_split -ff pdf png root --xlabel ${op} -maxNLL 20

		;;

	    debug)
		runScans.py 1 initial --freeze="r"  #--metadata dc_${dateS}_onelep_${yr}${op}.json #--unblind 
		runScans.py 1 scan --track  --freeze="r" #--metadata dc_${dateS}_onelep_${yr}${op}.json #--unblind
		mkEFTScan.py higgsCombine.${op}.individual.MultiDimFit.mH125.root -p k_${op} trackedParam_norm_WV --isNuis -o debug1D_${op}
		mv debug* ${eos_expected}/
		;;
	    impacts)
		python3 editDC.py ${op} ${yr} ${dateS} 
		cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
		createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
		runScans.py 1 initial --freeze=""   --metadata metadata.json  ${cmd_more_unb}
		runImpacts.py --ncores=8 --freeze=""  --metadata metadata.json ${cmd_more} 
		mv impacts_k_${op}.json ${impacts_dir}/impacts_${dateS}_k_${op}_${yr}.json
		mv impacts_k_${op}.pdf ${impacts_dir}/impacts_${dateS}_k_${op}_${yr}.pdf
		;;
	    gofs)
		runScans.py 1 initial --freeze="" --unblind --metadata metadata.json  #--action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
		runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --data  --ops k_${op} 
		runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --throw --ops k_${op} --ntoys=500 --parallel 100  --snapshot MultiDimFit
		runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --plot  --ops k_${op} 
		mv gof_plot_k_${op}* ${unblind}/
		;;
	    bundles)
		makeBundle.py --datacard dc_${dateS}_onelep_${yr}${op}.txt --output bundle_${op}
		
	esac
    done
done

#for yr in fullRun2 #2016combo 2017 2018  2016 2016APV
#do
#    for op in  "${!mixed[@]}";
#    do
#	python3 mergeCards.py ${yr} ${dateS} ${op}
#	removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
#	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
#	createJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt --binname WV_sm_lin_quad
#	createCombineJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt
#	cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
##
#	#cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
#	createWS.py 2  #this one looks for metadata.json
#	runScans.py 2 initial  # --range 3,3 #this one looks for metadata.json
#	runScans.py 2 scan  --doSplitPoints=500 #--range 3,3
#	runPlots.py 2
#	mv scan*.p* ${eos_expected}/ 
#    done
#done



#["cjj11_cjd8"]="cjj11\,cjd8"           


#	    removeSyst.py --datacard dc_${dateS}_onelep_${yr}${op}.txt  --remove CMS_scale_j_EC2,CMS_scale_j_EC2_2016,CMS_scale_j_EC2_2016APV,CMS_scale_j_EC2_2018,CMS_scale_j_HF,CMS_scale_j_HF_2016,CMS_scale_j_HF_2016APV,CMS_scale_j_HF_2017,CMS_scale_j_HF_2018 --samples WV_sm,WV_quad_${op},WV_sm_lin_quad_${op}
#	convertEFTindices.py --datacard datacard.txt
	## following block for running scans
	#runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
	#runScans.py 1 initial	
 	#runImpacts.py --ncores=8 --metadata metadata.json 
 	#mv impacts_k_${op}.json ${eos}/impacts_${dateS}_k_${op}_${yr}.json
 	#mv impacts_k_${op}.pdf ${eos}/impacts_${dateS}_k_${op}_${yr}.pdf
	#rm higgsCombine*



##python3 mkEFTScan_v1.py scans_obs/higgsCombine.cWfullRun2.individual.MultiDimFit.mH125.root -ml "Expected" -others scans_obs/higgsCombine.cWfullRun2.individual_unblind.MultiDimFit.mH125.root:2:2:"Observed" -cms -preliminary -lumi 138 -p k_cW -o /eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/Unblinding/cW_test -ff pdf png root
