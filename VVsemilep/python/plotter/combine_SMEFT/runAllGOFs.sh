#!/bin/env bash
dateS="2025-11-25"
#eos="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/Unblinding/Step1/GOF/"
eos="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/Unblinding/Step1_floatSM/"
[ ! -d "${eos}" ] && mkdir -p "${eos}"
cp ~/public/index.php ${eos}/; 

declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )




declare -A ops=( ["cHWB"]="cHWB" ["cHWBtil"]="cHWBtil" ) #["cjj11"]="cjj11" ) #["cHj3"]="cHj3" ) #["cHu"]="cHu" ["cjj18"]="cjj18" ["clu"]="clu" ["clj1"]="clj1" ["cld"]="cld" ["cHl3"]="cHl3" ["cHj3"]="cHj3" ) # ["clj3"]="clj3" ["cHj1"]="cHj1" ["cll1"]="cll1" ["cjj31"]="cjj31" ["cjj38"]="cjj38" ["cW"]="cW" ["cWtil"]="cWtil" ["cHd"]="cHd")
# ["cHWB"]="cHWB" ["cHWBtil"]="cHWBtil" ["cjj18"]="cjj18" ["cjj11"]="cjj11"  ["cjj38"]="cjj38" ["cjd1"]="cjd1" ["cju1"]="cju1" ) #,

#declare -A ops=( ["cw"]="cw" ["cb"]="cb" ["c3w"]="c3w" ["Odd_c3w"]="Odd_c3w" ["Odd_cw"]="Odd_cw")

declare -A srange=( ["Odd_c3w"]="2" ["Odd_cw"]="3" ["c3w"]="2" ["cW"]="0.15" ["clu"]="0.75" ["cw"]="2" ["cb"]="5.5" ["cnb"]="2" ["cHWB"]="3.0" ["clj1"]="1.5" ["cHj1"]="1" ["cHD"]="0.3" ["cHDD"]="3" ["cHWBtil"]="3.0" ["cHWtil"]="4" ['cHd']="0.3" ["cHe"]="1" ["cHj1"]="0.2" ["cHj3"]="0.1" ["cHl1"]="3" ["cHl3"]="3" ["cHu"]="0.2" ["cHG"]="3" ["cHe"]="3" ["cWtil"]="0.2" ["ced"]="4.0" ["ceu"]="3.0" ["cje"]="0.1" ["cld"]="2" ["clj3"]="1.0" ["cll1"]="4.0" ["cjd8"]="3" ["cud8"]="1" ["cud1"]="1" ["cjj31"]="0.1" ["cHGtil"]="3" ["cju1"]="1" ["cuu8"]="2" ["cdd8"]="4" ["cuu1"]="2" ["cdd1"]="3" ["cju8"]="3" ["cGtil"]="3" ["cjj38"]="0.15" ["cjj11"]="0.5" ["cjj18"]="1.0" ["cG"]="3" ["cjd1"]="1"  )


for yr in  fullRun2 #2017 2018 2016APV 2016 2016combo # ullRun2 
do
    for op in  "${!ops[@]}";
    do
	python3 mergeCards.py ${yr} ${dateS} ${op}
	#echo ${lumis[${yr}]}
	removeMCstatEFT.py  --datacard dc_${dateS}_onelep_${yr}${op}.txt
	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	createJson.py --datacard datacard.txt  --binname WV_sm_lin_quad
	createCombineJson.py --datacard datacard.txt
	createWS.py 1
	runScans.py 1 initial --unblind
	#runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --data  --ops k_${op} 
	#runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --throw --ops k_${op} --ntoys=500 --parallel 100  --snapshot MultiDimFit
	#runGoF.py --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --plot  --ops k_${op} 
	#mv gof_plot_k_${op}* ${eos}/
	runImpacts.py  --metadata metadata.json --unblind --blind-poi --ncores=8 # --istep=1 #
	mv impacts_k_${op}.json ${eos}/impacts_${dateS}_k_${op}_${yr}.json
        mv impacts_k_${op}.pdf ${eos}/impacts_${dateS}_k_${op}_${yr}.pdf
	#rm higgsCombine* 
	range=${srange[${op}]} 
	#cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
	#removeMCstatEFT.py  dc_${dateS}_onelep_${yr}${op}.txt
 	#createJson.py --datacard datacard.txt   --binname WV_sm_lin_quad
 	#createCombineJson.py --datacard datacard.txt
	#createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
	#python3 runAllGOFs.py --w model_${op}.root --doToys --op ${op}
	#combine -M GoodnessOfFit model_${op}.root --algo=saturated
	#combine -M GoodnessOfFit  model_${op}.root  --algo=saturated -t <number-of-toys> -s <seed>
	#runScans.py 1 initial --unblind --metadata metadata.json  #--action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
	#runGoF.py --data --ops ${ops[${op}]} --workspace  higgsCombine.initialFit_${op}.MultiDimFit.mH125.root #higgsCombine.initialFit_cw.MultiDimFit.mH125.root
	#runGoF.py --throw --ops ${ops[${op}]} --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root --parallel 10 #--ntoys 50
	#runGoF.py --plot  --ops ${ops[${op}]} --workspace higgsCombine.initialFit_${op}.MultiDimFit.mH125.root
	#mv gof_plot_${op}* ${eos}/${yr}/
    done
done

#complicated cHj3
