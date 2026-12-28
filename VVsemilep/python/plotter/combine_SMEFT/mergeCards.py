import optparse, subprocess, datetime, math, array, copy, os, re, sys,shutil
lumis = {
    '2016APV': '19.5', #with HIPM
    '2016': '16.8', #without HIPM
    '2017': '41.5',
    '2018': '59.8',
    'run2': '137.6',
    'fullRun2': '137.6',
    '2016combo': '36.3',
}
plots_odir="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/"
baseDir=os.getcwd()
cards_dir='Cards/'

options = "--robustFit=1 --setRobustFitTolerance=0.2 --cminDefaultMinimizerStrategy=0 --X-rtd=MINIMIZER_analytic --X-rtd MINIMIZER_MaxCalls=99999999999 --cminFallbackAlgo Minuit2,Migrad,0:0.2 --stepSize=0.005 --X-rtd FITTER_NEW_CROSSING_ALGO --X-rtd FITTER_NEVER_GIVE_UP --X-rtd FITTER_BOUND"




def combineCards(yr,FS,WC,pf,runOn="full",splitsig=True):
    date_dC=date+("_"+pf if len (pf) > 0 else "")
    eft_sig='_%s'%WC if len(WC)>0 else ''
    pf='' if  "full" in runOn else '_'+runOn
    finalDC=f'dc_{date_dC}_{FS}_{yr}{WC}{pf}.txt'
    topCRpart='';wjCRpart='';sigpart='';
    if "full" in runOn or "topCR" in runOn: 
        topCRpart= f'el_top_cr_{yr}=Cards/cards_{date_dC}_boosted_el_topCR_incl_mWV_{yr}/boosted_el_topCR_incl_{WC}_{yr}.txt mu_top_cr_{yr}=Cards/cards_{date_dC}_boosted_mu_topCR_incl_mWV_{yr}/boosted_mu_topCR_incl_{WC}_{yr}.txt'
    if "full" in runOn or "wjCR" in runOn:
        wjCRpart= f'mu_wj_cr_hi_{yr}=Cards/cards_{date_dC}_boosted_mu_wjCR_hi_mWV_{yr}/boosted_mu_wjCR_hi_{WC}_{yr}.txt mu_wj_cr_lo_{yr}=Cards/cards_{date_dC}_boosted_mu_wjCR_lo_mWV_{yr}/boosted_mu_wjCR_lo_{WC}_{yr}.txt   el_wj_cr_hi_{yr}=Cards/cards_{date_dC}_boosted_el_wjCR_hi_mWV_{yr}/boosted_el_wjCR_hi_{WC}_{yr}.txt el_wj_cr_lo_{yr}=Cards/cards_{date_dC}_boosted_el_wjCR_lo_mWV_{yr}/boosted_el_wjCR_lo_{WC}_{yr}.txt'
    if "full" in runOn:
        if splitsig:
            sigpart=f'mu_sig_hi_{WC}_{yr}=Cards/cards_{date_dC}_boosted_mu_sig_hi_mWV_{yr}/boosted_mu_sig_hi_{WC}_{yr}.txt mu_sig_lo_{WC}_{yr}=Cards/cards_{date_dC}_boosted_mu_sig_lo_mWV_{yr}/boosted_mu_sig_lo_{WC}_{yr}.txt   el_sig_hi_{WC}_{yr}=Cards/cards_{date_dC}_boosted_el_sig_hi_mWV_{yr}/boosted_el_sig_hi_{WC}_{yr}.txt el_sig_lo_{WC}_{yr}=Cards/cards_{date_dC}_boosted_el_sig_lo_mWV_{yr}/boosted_el_sig_lo_{WC}_{yr}.txt'
        else:
            sigpart= f'el_sig_{WC}_{yr}=Cards/cards_{date_dC}_boosted_el_sig_mWV_{yr}/boosted_el_sig{WC}_{yr}.txt  mu_sig_{WC}_{yr}=Cards/cards_{date_dC}_boosted_mu_sig_mWV_{yr}/boosted_mu_sig{WC}_{yr}.txt'
    cmd = f'combineCards.py   {sigpart} {topCRpart}  {wjCRpart} > {finalDC}'
    print(cmd)
    os.system(cmd)
    if "full" in runOn : 
        dC = open(finalDC, 'a')
        dC.write('''norm_tt       rateParam *{yr}  tt 1 [0,5]
norm_WJets_mu_{yr} rateParam mu*{yr}  WJets 1 [0,5]
norm_WJets_el_{yr} rateParam el*{yr}  WJets 1 [0,5]'''.format(yr=yr))
        dC.close()
    return finalDC

#norm_WV rateParam *{yr}  *sm* 1.0 [-10,10]
#norm_WV rateParam *{yr}  *quad* 1.0 [-10,10]




if __name__ == '__main__':

    year=sys.argv[1]
    date=sys.argv[2] #"2025-01-30" #datetime.date.today().isoformat()
    op=sys.argv[3]
    pf_input=""
    pf_output=""
    #for op in ['cw','c3w','cb','c3w_cb','cw_cb','c3w_cb']:
    if year == "fullRun2":
        dC18=combineCards("2018","onelep",op,pf_input,"full",True)
        dC17=combineCards("2017","onelep",op,pf_input,"full",True)
        dC16=combineCards("2016","onelep",op,pf_input,"full",True)
        dC16_apv=combineCards("2016APV","onelep",op,pf_input,"full",True)
        superdC='dc_{date}_onelep_{yr}{op}.txt'.format(date=date,op=op,yr=year)
        cmd='combineCards.py {yr1} {yr2} {yr3} {yr4} > {dc}'.format(dc=superdC,yr1=dC16,yr2=dC16_apv,yr3=dC17,yr4=dC18)
        os.system(cmd)
    elif year  == "2016combo":
        dC16=combineCards("2016","onelep",op,pf_input,"full",True)
        dC16_apv=combineCards("2016APV","onelep",op,pf_input,"full",True)
        superdC='dc_{date}_onelep_{yr}{op}.txt'.format(date=date,op=op,yr=year)
        cmd='combineCards.py {yr1} {yr2} > {dc}'.format(dc=superdC,yr1=dC16,yr2=dC16_apv)
        print(cmd)
        os.system(cmd)
    else:
        superdC=combineCards(year,"onelep",op,pf_input,"full",True)


