import optparse, subprocess, datetime, math, array, copy, os, re, sys,shutil
#from printLimits_smeft import *
lumis = {
    '2016APV': '19.5', #with HIPM
    '2016': '16.8', #without HIPM
    '2017': '41.5',
    '2018': '59.8',
    'run2': '137.6',
    'fullRun2': '138',
    '2016combo': '36.3',
}
d = {
    "Odd_c3w": "$\mathcal{O}_{\tilde{WWW}$",
    "Odd_cw" : "$\mathcal{O}_{\tilde{W}$",
    "cw"     : "$\mathcal{O}_{\PW}$",
    "cb"     : "$\mathcal{O}_{\PB}$",
    "c3w"    : "$\mathcal{O}_{\PW\PW\PW}$",
}
dateS="2026-02-06"
plots_odir="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2026-02-06/"
limit={};
#nicename={'cb':'\\cb', 'cw':'\\cw','c3w':'\\cwww','1sig':'68','2sig':'95','cW':'\\cW','clu':'\\clu'}

ops=['cb','c3w','cw','Odd_c3w','Odd_cw']
yrs=['2016combo','2017','2018','fullRun2']
for op in ops: 
    for yr in yrs: 
        print('op and yr',op,yr)
        lum=lumis[f'{yr}']
        cmd=f"mkEFTScan.py scans_obs/higgsCombine.{op}{yr}.individual_unblind.MultiDimFit.mH125.root  -ml \"Observed\" -p k_{op}  -lumi {lum} -cms -xlabel {op} -maxNLL 20 -o {plots_odir}/{op}_{yr}_{dateS}_split "
        output = subprocess.check_output(cmd, shell=True)
        #        print(output,type(output))
        limit[op+'_'+yr+'_1sig']=str(output).split('more')[0].replace('b\'','')
        limit[op+'_'+yr+'_2sig']=str(output).split('more')[-1].replace('\\n\'','')
        print('1sigma',str(output).split('more')[0].replace('b\'',''),'2sig',str(output).split('more')[-1].replace('\\n\'',''))


txtfilename = "{od}/table.txt".format(od=os.getcwd())
txtfile = open(txtfilename,'w')
fmtstring = "%-25s & %15s & %15s & %15s & %15s   \n \\\\"
for band in ['1sig','2sig']:
    txtfile.write("\\begin{table}[ht!] \n")
    txtfile.write("\\begin{tabular}{lllll} \n")
    txtfile.write("\\cline{1-1} \n")
    txtfile.write("\multicolumn{1}{|l|}{\multirow{2}{*}{Parameter}} & \multicolumn{4}{l}{Expected limits at is \% CL} \\\\ \n") #%(nicename[band]))
    txtfile.write("\multicolumn{1}{|l|}{}                           & 2016       & 2017      & 2018      & Run2      \\\\  \\cline{1-1} \n")
    for op in ops:
        txtfile.write(fmtstring %(d[op],limit[op+'_2016combo_'+band],limit[op+'_2017_'+band],limit[op+'_2018_'+band],limit[op+'_fullRun2_'+band]))
        txtfile.write(" \n \\hline \n")
    txtfile.write(" \\hline\n\end{tabular} \n")
    txtfile.write(" \\caption{Expected limits on the aTGC-parameters at sig \% confidence level.}\\label{tab:limitsEFT}") #%(band,band))
    txtfile.write(" \n \end{table}\n")
txtfile.close()
