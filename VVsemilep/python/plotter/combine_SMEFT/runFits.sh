#!/bin/env bash
dateS="2025-08-06"
eos="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/${dateS}/2Dscans/"
[ ! -d "${eos}" ] && mkdir -p "${eos}"
cp ~/public/index.php ${eos}/; 

declare -A lumis=( ["2016APV"]="19.5" ["2016"]="16.8" ["2017"]="41.5" ["2018"]="59.8" ["fullRun2"]="138" ["2016combo"]="36.3" )



#declare -A ops=(  ["cW"]="cW" ["cld"]="cld"  ["cjj31"]="cjj31" ["cju1"]="cju1" ["clu"]="clu" ["cll1"]="cll1" ["cHj3"]="cHj3" ["cll1"]="cll1"  ["cHd"]="cHd"  ["cjj38"]="cjj38" ["cHj1"]="cHj1"  ["cHWB"]="cHWB" ["cHl3"]="cHl3" ["cjd1"]="cjd1"  ["cWtil"]="cWtil" ["clj3"]="clj3" ["cjj11"]="cjj11" ["cHu"]="cHu"  ["cHWBtil"]="cHWBtil" ["clj1"]="clj1" ["cjj18"]="cjj18" ["cW"]="cW" ["cld"]="cld" )


#["cG"]="cG" ["cHDD"]="cHDD" ["cHWtil"]="cHWtil" ["cuu8"]="cuu8" ["cdd8"]="cdd8" ["cuu1"]="cuu1" ["cdd1"]="cdd1" ["cHG"]="cHG" ["cHe"]="cHe" ["cHl1"]="cHl1" ["ceu"]="ceu"  ["cHGtil"]="cHGtil"  ["cGtil"]="cGtil"  ["ced"]="ced" ["cju8"]="cju8" ["cjd8"]="cjd8"

#declare -A ops=( ["Odd_c3w"]="Odd_c3w" ["Odd_cw"]="Odd_cw" ["cb"]="cb" ["cw"]="cw" ["c3w"]="c3w")


#  ["cje"]="cje"  ["cud8"]="cud8" ["cud1"]="cud1"   ["cHj3"]="cHj3"

declare -A mixed=( ["cw_cb"]="cw\,cb" ) #["Odd_c3w_Odd_cw"]="Odd_c3w\,Odd_cw" ) #["cb_Odd_c3w"]="cb\,Odd_c3w" ) #["cb_Odd_cw"]="cb\,Odd_cw"  # ["c3w_cw"]="c3w\,cw" ["c3w_cb"]="c3w\,cb"   )



#ops_smeft=['cll1','cG','cHd','cHDD','cHj3','cjj38','cHWtil','cHj1','cju1','cuu8','cdd8','cuu1','cdd1','cHG','cHe','cHl1', 'cHWB', 'cHl3', 'cju8', 'cjd1', 'clu',  'cWtil','clj3', 'cjj11','cHu',  'ceu','cHWBtil','ced','clj1','cjj18','cGtil','cW','cld','cje', 'cjd8','cud8','cud1','cjj31','cHGtil']


#declare -A ops=( ["cll1"]="cll1" ["cG"]="cG" ["cHd"]="cHd" ["cHDD"]="cHDD" ["cHj3"]="cHj3" ["cjj38"]="cjj38" ["cHWtil"]="cHWtil" ["cHj1"]="cHj1" ["cju1"]="cju1" ["cuu8"]="cuu8" ["cdd8"]="cdd8" ["cuu1"]="cuu1" ["cdd1"]="cdd1" ["cHG"]="cHG" ["cHe"]="cHe" ["cHl1"]="cHl1" ["cHWB"]="cHWB" ["cHl3"]="cHl3" ["cju8"]="cju8" ["cjd1"]="cjd1" ["clu"]="clu" ["cWtil"]="cWtil" ["clj3"]="clj3" ["cjj11"]="cjj11" ["cHu"]="cHu" ["ceu"]="ceu" ["cHWBtil"]="cHWBtil" ["ced"]="ced" ["clj1"]="clj1" ["cjj18"]="cjj18" ["cGtil"]="cGtil" ["cW"]="cW" ["cld"]="cld" ["cje"]="cje" ["cjd8"]="cjd8" ["cud8"]="cud8" ["cud1"]="cud1" ["cjj31"]="cjj31" ["cHGtil"]="cHGtil" )

declare -A srange=( ["Odd_c3w"]="1" ["Odd_cw"]="3" ["c3w"]="2" ["cW"]="0.15" ["clu"]="0.75" ["cw"]="2" ["cb"]="5.5" ["cnb"]="2" ["cHWB"]="3.0" ["clj1"]="1.5" ["cHj1"]="1" ["cHD"]="0.3" ["cHDD"]="3" ["cHWBtil"]="3.0" ["cHWtil"]="4" ['cHd']="0.3" ["cHe"]="1" ["cHj1"]="0.2" ["cHj3"]="0.1" ["cHl1"]="3" ["cHl3"]="3" ["cHu"]="0.1" ["cHG"]="3" ["cHe"]="3" ["cWtil"]="0.2" ["ced"]="4.0" ["ceu"]="3.0" ["cje"]="0.1" ["cld"]="2" ["clj3"]="1.0" ["cll1"]="4.0" ["cjd8"]="3" ["cud8"]="1" ["cud1"]="1" ["cjj31"]="0.1" ["cHGtil"]="3" ["cju1"]="1" ["cuu8"]="2" ["cdd8"]="4" ["cuu1"]="2" ["cdd1"]="3" ["cju8"]="3" ["cGtil"]="3" ["cjj38"]="0.15" ["cjj11"]="1" ["cjj18"]="1.0" ["cG"]="3" ["cjd1"]="1"  )




#Mops['c3wcw']='c3w\,cw'
#Mops['c3wcb']='c3w\,cb'
#Mops['cwcb']='cw\,cb'
#["clj3"]="clj3" ) #


#for yr in  fullRun2 #2016 2017 2018 2016APV 2016combo #fullRun2 
#do
#    for op in  "${!ops[@]}";
#    do
#	python3 mergeCards.py ${yr} ${dateS} ${op}
#	echo ${lumis[${yr}]}	
#	range=${srange[${op}]} 
# 	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
#	
# 	createJson.py --datacard datacard.txt   --binname WW_sm_lin_quad
# 	createCombineJson.py --datacard datacard.txt
#	createWS.py 1 quad --metadata metadata.json  --operators ${ops[${op}]}
#	#createWSforOperators.py --metadata metadata.json  --operators ${ops[${op}]}	
#	#runScansSingle.py 1 --metadata metadata.json  --action initial --operators ${ops[${op}]} --srange ${range} #--condor yes  --queue microcentury
# 	#runScansSingle.py 1 --metadata metadata.json  --action scan --operators ${ops[${op}]} --srange ${range} ${mopts} #--condor yes --queue microcentury
#	#mv higgsCombine.${op}.individual_statOnly.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root
# 	#mv higgsCombine.${op}.individual.MultiDimFit.mH125.root scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root
#	#mkEFTScan.py scans/higgsCombine.${op}${yr}.individual.MultiDimFit.mH125.root -ml "Stat+Sys" -others scans/higgsCombine.${op}${yr}.individual_statOnly.MultiDimFit.mH125.root:2:2:"Stat" -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos}/${op}_${yr}_${dateS}_split -ff pdf png root 
#	#runScans.py 1 initial
# 	#runImpacts.py  --metadata metadata.json  --ncores=8
# 	#mv impacts_k_${op}.json ${eos}/impacts_${dateS}_k_${op}_${yr}.json
# 	#mv impacts_k_${op}.pdf ${eos}/impacts_${dateS}_k_${op}_${yr}.pdf
#	#rm higgsCombine*
#    done
#done



for yr in fullRun2 #2016combo 2017 2018  2016 2016APV
do
    for op in  "${!mixed[@]}";
    do
	#python3 mergeCards.py ${yr} ${dateS} ${op}
	#cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	#createJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt --binname WW_sm_lin_quad
	createCombineJson.py --datacard dc_${dateS}_onelep_${yr}${op}.txt
	#cp metadata.json dc_${dateS}_onelep_${yr}${op}.json
	echo ${op}
	cp dc_${dateS}_onelep_${yr}${op}.json metadata.json
	cp dc_${dateS}_onelep_${yr}${op}.txt datacard.txt
	createWS.py 2  #this one looks for metadata.json
	runScans.py 2 initial # --verbose 3 #--range 3,3 #this one looks for metadata.json
	runScans.py 2 scan --doSplitPoints=100
	runPlots.py 2  #--range 3,3
	cp scan*.p* ${eos}/ 
    done
done

# 	mkEFTScan.py higgsCombine.${op}.individual.MultiDimFit.mH125.root -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos}/${op}_${yr}_${dateS} -ff pdf png root 
# 	mkEFTScan.py higgsCombine.${op}.individual_statOnly.MultiDimFit.mH125.root -cms -preliminary -lumi ${lumis[${yr}]} -p k_${op} -o ${eos}/${op}_${yr}_${dateS}_statOnly -ff pdf png root
 	#createWSforOperators.py --metadata metadata.json  --operators ${ops[${op}]}
