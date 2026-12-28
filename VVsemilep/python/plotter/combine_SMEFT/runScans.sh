#!/bin/env bash
dateS="2025-11-25"
#eos="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/Unblinding/Step1/GOF/"

eos_expected="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/"
[ ! -d "${eos_expected}" ] && mkdir -p "${eos_expected}"
cp ~/public/index.php ${eos_expected}/; 
eos_2dscans="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/2Dscans/"
[ ! -d "${eos_2dscans}" ] && mkdir -p "${eos_2dscans}"
cp ~/public/index.php ${eos_2dscans}/; 

declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )


declare -A ops_eft=( ["Odd_c3w"]="Odd_c3w" ["Odd_cw"]="Odd_cw" ["cb"]="cb" ["cw"]="cw" ["c3w"]="c3w")
declare -A mixed_eft=( ["cw_cb"]="cw\,cb" ["Odd_c3w_Odd_cw"]="Odd_c3w\,Odd_cw" ["cb_Odd_c3w"]="cb\,Odd_c3w" ["cb_Odd_cw"]="cb\,Odd_cw" ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb" )
#declare -A ops=( ["cjj11"]="cjj11" ["cW"]="cW" ["cHj3"]="cHj3"  ["cHWB"]="cHWB" ["clj3"]="clj3"  ["clj1"]="clj1" ["cjj18"]="cjj18" )

declare -A ops=(["cld"]="cld" ["cjj31"]="cjj31" ["clu"]="clu" ["cll1"]="cll1" ["cHd"]="cHd" ["cHj1"]="cHj1" ["clj1"]="clj1" ["cjj18"]="cjj18" ["cjj11"]="cjj11" ["cW"]="cW" ["clj3"]="clj3" ["cjj38"]="cjj38" ["cWtil"]="cWtil" ["cju1"]="cju1" ["cHu"]="cHu" ["cHWBtil"]="cHWBtil"  ["cHl3"]="cHl3" ["cHWB"]="cHWB" ["cHj3"]="cHj3" ["cjd1"]="cjd1" )





#declare -A mixed=(  ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb"=["cw_cb"]="cw\,cb" ["Odd_cw_Odd_c3w"]="Odd_cw\,Odd_c3w" )
declare -A mixed=(
["clu_cld"]="clu\,cld"
["cHWB_cHu"]="cHWB\,cHu"
["cjj11_clj1"]="cjj11\,clj1"
["cjj11_cHu"]="cjj11\,cHu"
["cjd1_cjj11"]="cjd1\,cjj11"
["cHj1_clu"]="cHj1\,clu"
["cjj38_cjj18"]="cjj38\,cjj18"
["cHj1_cHWBtil"]="cHj1\,cHWBtil"
["cjj11_cjj18"]="cjj11\,cjj18"
["cjd1_clj3"]="cjd1\,clj3"
["cHl3_clu"]="cHl3\,clu"
["cHd_clj3"]="cHd\,clj3"
["clj3_cld"]="clj3\,cld"
["cWtil_cW"]="cWtil\,cW"
["cju1_cld"]="cju1\,cld"
["cHj1_cjj31"]="cHj1\,cjj31"
["clu_cjj31"]="clu\,cjj31"
["cHj3_cjd1"]="cHj3\,cjd1"
["cHj1_cjj18"]="cHj1\,cjj18"
["cjj38_clu"]="cjj38\,clu"
["cll1_cjj38"]="cll1\,cjj38"
["cHd_cW"]="cHd\,cW"
["cju1_clj3"]="cju1\,clj3"
["clj3_cjj31"]="clj3\,cjj31"
["cHl3_cW"]="cHl3\,cW"
["cjj38_cWtil"]="cjj38\,cWtil"
["cHu_clj1"]="cHu\,clj1"
["cWtil_clj1"]="cWtil\,clj1"
["cju1_cHl3"]="cju1\,cHl3"
["cHd_cjd1"]="cHd\,cjd1"
["cHd_cjj38"]="cHd\,cjj38"
["cHd_cjj11"]="cHd\,cjj11"
["cju1_cjj18"]="cju1\,cjj18"
["cjj11_cld"]="cjj11\,cld"
["clu_cWtil"]="clu\,cWtil"
["cll1_cHl3"]="cll1\,cHl3"
["cHd_cHWBtil"]="cHd\,cHWBtil"
["cW_cjj31"]="cW\,cjj31"
["cHu_cjj18"]="cHu\,cjj18"
["cll1_cHd"]="cll1\,cHd"
["cHu_cHWBtil"]="cHu\,cHWBtil"
["cll1_clj3"]="cll1\,clj3"
["cHj3_cHWBtil"]="cHj3\,cHWBtil"
["cHj3_cjj11"]="cHj3\,cjj11"
["cWtil_clj3"]="cWtil\,clj3"
["cHd_cld"]="cHd\,cld"
["cHl3_clj1"]="cHl3\,clj1"
["cll1_cju1"]="cll1\,cju1"
["cjj38_clj1"]="cjj38\,clj1"
["clj3_cHWBtil"]="clj3\,cHWBtil"
["clj3_cHu"]="clj3\,cHu"
["clj3_cW"]="clj3\,cW"
["cll1_cHj3"]="cll1\,cHj3"
["cju1_clj1"]="cju1\,clj1"
["cHj1_cjj11"]="cHj1\,cjj11"
["cHj1_clj1"]="cHj1\,clj1"
["clu_clj1"]="clu\,clj1"
["cHWB_cW"]="cHWB\,cW"
["cHj3_clu"]="cHj3\,clu"
["cHu_cW"]="cHu\,cW"
["cHWB_clj3"]="cHWB\,clj3"
["clu_cW"]="clu\,cW"
["cjj38_cjd1"]="cjj38\,cjd1"
["cHWB_cHl3"]="cHWB\,cHl3"
["cHl3_cHWBtil"]="cHl3\,cHWBtil"
["cHj1_cHu"]="cHj1\,cHu"
["cjd1_clu"]="cjd1\,clu"
["cHd_cjj31"]="cHd\,cjj31"
["clj1_cjj31"]="clj1\,cjj31"
["cjj38_cju1"]="cjj38\,cju1"
["cHWB_clu"]="cHWB\,clu"
["clu_cHu"]="clu\,cHu"
["cHj3_cHl3"]="cHj3\,cHl3"
["cHWB_cjd1"]="cHWB\,cjd1"
["cHj3_cjj18"]="cHj3\,cjj18"
["cju1_cjj11"]="cju1\,cjj11"
["cHd_cju1"]="cHd\,cju1"
["cHWB_cjj18"]="cHWB\,cjj18"
["clj3_cjj11"]="clj3\,cjj11"
["cll1_cjd1"]="cll1\,cjd1"
["cHd_cjj18"]="cHd\,cjj18"
["cjj38_cW"]="cjj38\,cW"
["clj3_cjj18"]="clj3\,cjj18"
["cWtil_cjj18"]="cWtil\,cjj18"
["cju1_cHWBtil"]="cju1\,cHWBtil"
["cHj1_cHl3"]="cHj1\,cHl3"
["cjj38_cjj31"]="cjj38\,cjj31"
["cHd_cWtil"]="cHd\,cWtil"
["cll1_cW"]="cll1\,cW"
["cHj1_clj3"]="cHj1\,clj3"
["cHWBtil_cjj31"]="cHWBtil\,cjj31"
["cHj3_cW"]="cHj3\,cW"
["cHj1_cWtil"]="cHj1\,cWtil"
["cHu_cld"]="cHu\,cld"
["cWtil_cHWBtil"]="cWtil\,cHWBtil"
["cjj18_cjj31"]="cjj18\,cjj31"
["cHd_cHj1"]="cHd\,cHj1"
["cjd1_cjj18"]="cjd1\,cjj18"
["cHl3_cjd1"]="cHl3\,cjd1"
["clj1_cjj18"]="clj1\,cjj18"
["cjd1_cWtil"]="cjd1\,cWtil"
["cHj3_cjj38"]="cHj3\,cjj38"
["cld_cjj31"]="cld\,cjj31"
["cHd_cHu"]="cHd\,cHu"
["cju1_cHu"]="cju1\,cHu"
["cjd1_cld"]="cjd1\,cld"
["cHWB_cWtil"]="cHWB\,cWtil"
["clj1_cW"]="clj1\,cW"
["cjj38_cHWBtil"]="cjj38\,cHWBtil"
["cjj38_cHu"]="cjj38\,cHu"
["cjj18_cld"]="cjj18\,cld"
["cHj3_cHWB"]="cHj3\,cHWB"
["cHj1_cHWB"]="cHj1\,cHWB"
["cHj3_clj3"]="cHj3\,clj3"
["cll1_cld"]="cll1\,cld"
["cll1_cWtil"]="cll1\,cWtil"
["cHl3_cjj31"]="cHl3\,cjj31"
["cjj11_cHWBtil"]="cjj11\,cHWBtil"
["cHl3_cjj11"]="cHl3\,cjj11"
["cjj11_cjj31"]="cjj11\,cjj31"
["cju1_cjj31"]="cju1\,cjj31"
["cjj38_cHWB"]="cjj38\,cHWB"
["cHWB_cHWBtil"]="cHWB\,cHWBtil"
["cHWB_cjj11"]="cHWB\,cjj11"
["clj3_clj1"]="clj3\,clj1"
["cHd_clj1"]="cHd\,clj1"
["cju1_cjd1"]="cju1\,cjd1"
["clu_clj3"]="clu\,clj3"
["cll1_cHu"]="cll1\,cHu"
["cHj1_cW"]="cHj1\,cW"
["cHWBtil_clj1"]="cHWBtil\,clj1"
["cHWBtil_cjj18"]="cHWBtil\,cjj18"
["cll1_clu"]="cll1\,clu"
["cHu_cjj31"]="cHu\,cjj31"
["cju1_cWtil"]="cju1\,cWtil"
["cHd_clu"]="cHd\,clu"
["cHl3_cld"]="cHl3\,cld"
["cHl3_cHu"]="cHl3\,cHu"
["clu_cjj11"]="clu\,cjj11"
["cjj38_cHj1"]="cjj38\,cHj1"
["cju1_clu"]="cju1\,clu"
["cjd1_clj1"]="cjd1\,clj1"
["cHj3_cju1"]="cHj3\,cju1"
["clu_cHWBtil"]="clu\,cHWBtil"
["cll1_clj1"]="cll1\,clj1"
["cWtil_cjj31"]="cWtil\,cjj31"
["cHl3_cjj18"]="cHl3\,cjj18"
["cHj3_cld"]="cHj3\,cld"
["cjj11_cW"]="cjj11\,cW"
["cjj38_clj3"]="cjj38\,clj3"
["cjj38_cld"]="cjj38\,cld"
["cHj3_cjj31"]="cHj3\,cjj31"
["cHWB_cjj31"]="cHWB\,cjj31"
["cjj38_cjj11"]="cjj38\,cjj11"
["cHd_cHWB"]="cHd\,cHWB"
["cHj1_cjd1"]="cHj1\,cjd1"
["cjj38_cHl3"]="cjj38\,cHl3"
["cHWB_clj1"]="cHWB\,clj1"
["cHj3_clj1"]="cHj3\,clj1"
["cll1_cjj18"]="cll1\,cjj18"
["clj1_cld"]="clj1\,cld"
["cjj18_cW"]="cjj18\,cW"
["cll1_cHWBtil"]="cll1\,cHWBtil"
["cHd_cHj3"]="cHd\,cHj3"
["cHl3_cWtil"]="cHl3\,cWtil"
["cll1_cHj1"]="cll1\,cHj1"
["cHj1_cju1"]="cHj1\,cju1"
["cju1_cW"]="cju1\,cW"
["cHj3_cHj1"]="cHj3\,cHj1"
["cW_cld"]="cW\,cld"
["clu_cjj18"]="clu\,cjj18"
["cHj3_cHu"]="cHj3\,cHu"
["cHl3_clj3"]="cHl3\,clj3"
["cju1_cHWB"]="cju1\,cHWB"
["cll1_cjj31"]="cll1\,cjj31"
["cHWBtil_cld"]="cHWBtil\,cld"
["cWtil_cjj11"]="cWtil\,cjj11"
["cHWBtil_cW"]="cHWBtil\,cW"
["cHj1_cld"]="cHj1\,cld"
["cjd1_cW"]="cjd1\,cW"
["cHj3_cWtil"]="cHj3\,cWtil"
["cll1_cHWB"]="cll1\,cHWB"
["cWtil_cld"]="cWtil\,cld"
["cjd1_cjj31"]="cjd1\,cjj31"
["cWtil_cHu"]="cWtil\,cHu"
["cHWB_cld"]="cHWB\,cld"
["cjd1_cHu"]="cjd1\,cHu"
["cll1_cjj11"]="cll1\,cjj11"
["cHd_cHl3"]="cHd\,cHl3"
["cjd1_cHWBtil"]="cjd1\,cHWBtil"
)


declare -A srange=( ["Odd_c3w"]="2" ["Odd_cw"]="3" ["c3w"]="2" ["cW"]="0.15" ["clu"]="0.75" ["cw"]="2" ["cb"]="5.5" ["cnb"]="2" ["cHWB"]="2.5" ["clj1"]="1.5" ["cHj1"]="0.2" ["cHD"]="0.3" ["cHDD"]="3" ["cHWBtil"]="2.5" ["cHWtil"]="4" ['cHd']="0.3" ["cHe"]="1" ["cHj1"]="0.2" ["cHj3"]="0.1" ["cHl1"]="3" ["cHl3"]="3" ["cHu"]="0.2" ["cHG"]="3" ["cHe"]="3" ["cWtil"]="0.2" ["ced"]="4.0" ["ceu"]="3.0" ["cje"]="0.1" ["cld"]="2" ["clj3"]="1.0" ["cll1"]="4.0" ["cjd8"]="3" ["cud8"]="1" ["cud1"]="1" ["cjj31"]="0.1" ["cHGtil"]="3" ["cju1"]="1" ["cuu8"]="2" ["cdd8"]="4" ["cuu1"]="2" ["cdd1"]="3" ["cju8"]="3" ["cGtil"]="3" ["cjj38"]="0.15" ["cjj11"]="0.5" ["cjj18"]="1.0" ["cG"]="3" ["cjd1"]="1"  )


for yr in  fullRun2 #2016 2017 2018 2016APV 2016combo #fullRun2 
do
    for op in  "${!ops[@]}";
    do
	python3 mergeCards.py ${yr} ${dateS} ${op}
	removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	range=${srange[${op}]}
	#rm datacard.txt metadata.json
 	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	#cp dc_${dateS}_onelep_${yr}${op}.json  metadata.json
 	createJson.py --datacard datacard.txt   --binname WV_sm_lin_quad
 	createCombineJson.py --datacard datacard.txt
	cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
	createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
	#runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} #--srange ${range} ${mopts} #--condor yes --queue microcentury --points 100
	#runScansSingle.py 1 --metadata metadata.json  --action scan --operators ${ops[${op}]} #--srange ${range} ${mopts} --points 100
	#mv higgsCombine.${op}.individual_statOnly.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root
 	#mv higgsCombine.${op}.individual.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
	#mkEFTScan.py scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Stat+Sys" -others scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root:2:2:"Stat" -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos_expected}/${op}_${yr}_${dateS}_split -ff pdf png root 
	##rm higgsCombine.*

	runScans.py 1 initial
	runImpacts.py --ncores=8 --metadata metadata.json
	mv impacts_k_${op}.json ${eos_expected}/impacts_${dateS}_k_${op}_${yr}.json
        mv impacts_k_${op}.pdf ${eos_expected}/impacts_${dateS}_k_${op}_${yr}.pdf
	
#
#	runScans.py 1 initial --unblind --metadata metadata.json  #--action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
#	runGoF.py --data
#	runGoF.py --throw --ops ${ops[${op}]}
	## following block for running scans
	#runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
	#runScans.py 1 initial	
 	#runImpacts.py --ncores=8 --metadata metadata.json 
 	#mv impacts_k_${op}.json ${eos}/impacts_${dateS}_k_${op}_${yr}.json
 	#mv impacts_k_${op}.pdf ${eos}/impacts_${dateS}_k_${op}_${yr}.pdf
	#rm higgsCombine*
    done
done

for yr in fullRun2 #2016combo 2017 2018  2016 2016APV
do
    for op in  "${!mixed[@]}";
    do
	python3 mergeCards.py ${yr} ${dateS} ${op}
	removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	createJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt --binname WV_sm_lin_quad
	createCombineJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt
	cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
##
	#cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
	createWS.py 2  #this one looks for metadata.json
	runScans.py 2 initial  # --range 3,3 #this one looks for metadata.json
	runScans.py 2 scan  --doSplitPoints=500 #--range 3,3
	runPlots.py 2
	mv scan*.p* ${eos_expected}}/ 
    done
done

# 	mkEFTScan.py higgsCombine.${op}.individual.MultiDimFit.mH125.root -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos}/${op}_${yr}_${dateS} -ff pdf png root 
# 	mkEFTScan.py higgsCombine.${op}.individual_statOnly.MultiDimFit.mH125.root -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos}/${op}_${yr}_${dateS}_statOnly -ff pdf png root


#["cjj11_cjd8"]="cjj11\,cjd8"           
