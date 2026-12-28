#!/bin/bash


echo 'i am in this directory'
echo $PWD

#cd  /eos/cms/store/group/phys_smp/ec/
#du -sh * 
cd /afs/cern.ch/work/a/anmehta/public/latest_combine/CMSSW_14_1_0_pre4/src/HiggsAnalysis/
#
source /cvmfs/cms.cern.ch/cmsset_default.sh
eval `scram runtime -sh`
cd tools;
source env.sh;
cd ../../
#
echo 'i am in this directory'
echo $PWD
#bash runFits_smeft.sh

#bash mainS.sh debug smeft
#bash mainS.sh debug eft
#bash mainS.sh scans smeft
#bash mainS.sh scans eft
#bash mainS.sh impacts smeft unblind
#bash mainS.sh impacts eft unblind
#bash mainS.sh impacts eft 
#bash mainS.sh impacts smeft unblind
#bash mainS.sh impacts eft unblind

#bash mainS.sh scansObs smeft unblind
#bash mainS.sh scansObs eft unblind


#bash runAllGOFs.sh
#bash runAllGOFs_eft.sh

#bash test.sh

#bash runFits_lin.sh 
#bash runFits_smeft.sh 
#bash runImpacts.sh
#bash runFits.sh #${1} ${2}
