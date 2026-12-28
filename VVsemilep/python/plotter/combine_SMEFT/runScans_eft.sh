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


declare -A ops=( ["Odd_c3w"]="Odd_c3w" ["Odd_cw"]="Odd_cw" ["cb"]="cb" ["cw"]="cw" ["c3w"]="c3w")
declare -A mixed=( ["cw_cb"]="cw\,cb" ["Odd_c3w_Odd_cw"]="Odd_c3w\,Odd_cw" ["cb_Odd_c3w"]="cb\,Odd_c3w" ["cb_Odd_cw"]="cb\,Odd_cw" ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb" )
#declare -A ops=( ["cjj11"]="cjj11" ["cW"]="cW" ["cHj3"]="cHj3"  ["cHWB"]="cHWB" ["clj3"]="clj3"  ["clj1"]="clj1" ["cjj18"]="cjj18" )

#declare -A ops=( ["cW"]="cW" ["cjj11"]="cjj11" ["cld"]="cld" ["cjj31"]="cjj31" ["clu"]="clu" ["cHj3"]="cHj3" ["cll1"]="cll1"  ["cHd"]="cHd"  ["cjj38"]="cjj38" ["cHj1"]="cHj1"  ["cHWB"]="cHWB" ["cHl3"]="cHl3"  ["cWtil"]="cWtil" ["clj3"]="clj3"  ["cHu"]="cHu" ["cHWBtil"]="cHWBtil" ["clj1"]="clj1" ["cjj18"]="cjj18" ) #["cju1"]="cju1" ["cjd1"]="cjd1" )





#declare -A mixed=(  ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb"=["cw_cb"]="cw\,cb" ["Odd_cw_Odd_c3w"]="Odd_cw\,Odd_c3w" )


declare -A srange=( ["Odd_c3w"]="2" ["Odd_cw"]="3" ["c3w"]="2" ["cW"]="0.15" ["clu"]="0.75" ["cw"]="2" ["cb"]="5.5" ["cnb"]="2" ["cHWB"]="2.5" ["clj1"]="1.5" ["cHj1"]="0.2" ["cHD"]="0.3" ["cHDD"]="3" ["cHWBtil"]="2.5" ["cHWtil"]="4" ['cHd']="0.3" ["cHe"]="1" ["cHj1"]="0.2" ["cHj3"]="0.1" ["cHl1"]="3" ["cHl3"]="3" ["cHu"]="0.2" ["cHG"]="3" ["cHe"]="3" ["cWtil"]="0.2" ["ced"]="4.0" ["ceu"]="3.0" ["cje"]="0.1" ["cld"]="2" ["clj3"]="1.0" ["cll1"]="4.0" ["cjd8"]="3" ["cud8"]="1" ["cud1"]="1" ["cjj31"]="0.1" ["cHGtil"]="3" ["cju1"]="1" ["cuu8"]="2" ["cdd8"]="4" ["cuu1"]="2" ["cdd1"]="3" ["cju8"]="3" ["cGtil"]="3" ["cjj38"]="0.15" ["cjj11"]="0.5" ["cjj18"]="1.0" ["cG"]="3" ["cjd1"]="1"  )


for yr in  fullRun2 #2016 2017 2018 2016APV 2016combo #fullRun2 
do
    for op in  "${!ops[@]}";
    do
	python3 mergeCards.py ${yr} ${dateS} ${op}
	removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	#range=${srange[${op}]}
	rm datacard.txt metadata.json
 	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
 	createJson.py --datacard datacard.txt   --binname WW_sm_lin_quad
 	createCombineJson.py --datacard datacard.txt
	cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
	#cp dc_${dateS}_onelep_${yr}${op}.json  metadata.json
	
	createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
 	runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} #--srange ${range} ${mopts} #--condor yes --queue microcentury
	runScansSingle.py 1 --metadata metadata.json  --action scan --operators ${ops[${op}]} #--srange ${range} ${mopts}
	mv higgsCombine.${op}.individual_statOnly.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root
 	mv higgsCombine.${op}.individual.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
	mkEFTScan.py scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Stat+Sys" -others scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root:2:2:"Stat" -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos_expected}/${op}_${yr}_${dateS}_split -ff pdf png root 
	###rm higgsCombine.*
	#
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
