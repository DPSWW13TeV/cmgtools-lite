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


#bash twoD_old.sh eft
bash twoD_old.sh smeft


