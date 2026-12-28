import os 
list_A=[
    "cHu_cld",
    "cHu_cW",
    "cHu_clj1",
    "cHd_cld",
    "cHd_cHu",

"cHd_cjj11",
"cHd_cW",
"cHd_cHWB",
"cHd_cHj3",
"cHd_cHj1",
"cHd_cWtil",
"cHd_clj1",






"cjj11_cld",
"cjj11_cHu",
"cjj11_cW",
"cjj11_clj1",
"cW_cld",
"cHWB_cld",
"cHWB_cHu",

"cHWB_cjj11",
"cHWB_cW",
"cHWB_cWtil",
"cHWB_clj1",
"cHj3_cld",
"cHj3_cHu",

"cHj3_cjj11",
"cHj3_cW",
"cHj3_cHWB",
"cHj3_cHj1",
"cHj3_cWtil",
"cHj3_clj1",
"cHj1_cld",
"cHj1_cHu",

"cHj1_cjj11",
"cHj1_cW",
"cHj1_cHWB",
"cHj1_cWtil",
"cHj1_clj1",
"cWtil_cld",
"cWtil_cHu",
"cWtil_cjj11",
"cWtil_cW",
"cWtil_clj1",
"clj1_cld",
"clj1_cW",
"cWtil_clj3",
"cHWB_clj3",

"cHd_clj3",
"cHj1_clj3",
"cHj3_clj3",

"cjj38_clj3",
"cju1_clj3",
"clu_clj3",
"cjd1_clj3",
"clj3_cjj18",
"cWtil_cjj18",
"cHWB_cjj18",
"cHWBtil_cjj18",

"cHd_cjj18",
"cHu_cjj18",
"cHj1_cjj18",
"cHj3_cjj18",

"cjj38_cjj18",
"cju1_cjj18",
"clu_cjj18",
"cjj11_cjj18",
"cjd1_cjj18",
"clj1_cjj18",
"clj3_cW",
"cjj18_cW",
"cWtil_cW",
"cHWB_cW",
"cHWBtil_cW",

"cHd_cW",
"cHu_cW",
"cHj1_cW",
"cHj3_cW",

"cjj38_cW",
"cju1_cW",
"clu_cW",
"cjj11_cW",
"cjd1_cW",
"clj1_cW",
"cHWB_cWtil",

"cHd_cWtil",
"cHj1_cWtil",
"cHj3_cWtil",

"cjj38_cWtil",
"cju1_cWtil",
"clu_cWtil",
"cjd1_cWtil",
"cHd_cHWB",
"cHj1_cHWB",
"cHj3_cHWB",

"cjj38_cHWB",
"cju1_cHWB",
"clj3_cHWBtil",
"cWtil_cHWBtil",
"cHWB_cHWBtil",

"cHd_cHWBtil",
"cHu_cHWBtil",
"cHj1_cHWBtil",
"cHj3_cHWBtil",

"cjj38_cHWBtil",
"cju1_cHWBtil",
"clu_cHWBtil",
"cjj11_cHWBtil",
"cjd1_cHWBtil",








"clj3_cHu",
"cWtil_cHu",
"cHWB_cHu",

"cHd_cHu",
"cHj1_cHu",
"cHj3_cHu",

"cjj38_cHu",
"cju1_cHu",
"clu_cHu",
"cjj11_cHu",
"cjd1_cHu",
"cHd_cHj1",
"cHj3_cHj1",

"cjj38_cHj1",
"cHd_cHj3",

"cHd_cjj38",
"cHj3_cjj38",

"cHd_cju1",
"cHj1_cju1",
"cHj3_cju1",

"cjj38_cju1",
"cHWB_clu",

"cHd_clu",
"cHj1_clu",
"cHj3_clu",

"cjj38_clu",
"cju1_clu",
"cjd1_clu",
"clj3_cjj11",
"cWtil_cjj11",
"cHWB_cjj11",

"cHd_cjj11",
"cHj1_cjj11",
"cHj3_cjj11",

"cjj38_cjj11",
"cju1_cjj11",
"clu_cjj11",
"cjd1_cjj11",
"cHWB_cjd1",

"cHd_cjd1",
"cHj1_cjd1",
"cHj3_cjd1",

"cjj38_cjd1",
"cju1_cjd1",
"clj3_clj1",
"cWtil_clj1",
"cHWB_clj1",
"cHWBtil_clj1",

"cHd_clj1",
"cHu_clj1",
"cHj1_clj1",
"cHj3_clj1",

"cjj38_clj1",
"cju1_clj1",
"clu_clj1",
"cjj11_clj1",
"cjd1_clj1",
"clj3_cld",
"cjj18_cld",
"cW_cld",
"cWtil_cld",
"cHWB_cld",
"cHWBtil_cld",

"cHd_cld",
"cHu_cld",
"cHj1_cld",
"cHj3_cld",

"cjj38_cld",
"cju1_cld",
"clu_cld",
"cjj11_cld",
"cjd1_cld",
"clj1_cld",
"clj3_cjj31",
"cjj18_cjj31",
"cW_cjj31",
"cWtil_cjj31",
"cHWB_cjj31",
"cHWBtil_cjj31",

"cHd_cjj31",
"cHu_cjj31",
"cHj1_cjj31",
"cHj3_cjj31",

"cjj38_cjj31",
"cju1_cjj31",
"clu_cjj31",
"cjj11_cjj31",
"cjd1_cjj31",
"clj1_cjj31",
"cld_cjj31",
"cWtil_clj3",
"cHWB_clj3",

"cHd_clj3",
"cHj1_clj3",
"cHj3_clj3",

"cjj38_clj3",
"cju1_clj3",
"clu_clj3",
"cjd1_clj3",
"clj3_cjj18",
"cWtil_cjj18",
"cHWB_cjj18",
"cHWBtil_cjj18",

"cHd_cjj18",
"cHu_cjj18",
"cHj1_cjj18",
"cHj3_cjj18",

"cjj38_cjj18",
"cju1_cjj18",
"clu_cjj18",
"cjj11_cjj18",
"cjd1_cjj18",
"clj1_cjj18",
"clj3_cW",
"cjj18_cW",
"cWtil_cW",
"cHWB_cW",
"cHWBtil_cW",

"cHd_cW",
"cHu_cW",
"cHj1_cW",
"cHj3_cW",

"cjj38_cW",
"cju1_cW",
"clu_cW",
"cjj11_cW",
"cjd1_cW",
"clj1_cW",
"cHWB_cWtil",

"cHd_cWtil",
"cHj1_cWtil",
"cHj3_cWtil",

"cjj38_cWtil",
"cju1_cWtil",
"clu_cWtil",
"cjd1_cWtil",
"cHj1_cHWB",
"cHj3_cHWB",

"cjj38_cHWB",
"cju1_cHWB",
"clj3_cHWBtil",
"cWtil_cHWBtil",
"cHWB_cHWBtil",

"cHd_cHWBtil",
"cHu_cHWBtil",
"cHj1_cHWBtil",
"cHj3_cHWBtil",

"cjj38_cHWBtil",
"cju1_cHWBtil",
"clu_cHWBtil",
"cjj11_cHWBtil",
"cjd1_cHWBtil",








"clj3_cHu",
"cWtil_cHu",
"cHWB_cHu",

"cHd_cHu",
"cHj1_cHu",
"cHj3_cHu",

"cjj38_cHu",
"cju1_cHu",
"clu_cHu",
"cjj11_cHu",
"cjd1_cHu",
"cHd_cHj1",
"cHj3_cHj1",

"cjj38_cHj1",
"cHd_cHj3",

"cHd_cjj38",
"cHj3_cjj38",

"cHd_cju1",
"cHj1_cju1",
"cHj3_cju1",

"cjj38_cju1",
"cHWB_clu",

"cHd_clu",
"cHj1_clu",
"cHj3_clu",

"cjj38_clu",
"cju1_clu",
"cjd1_clu",
"clj3_cjj11",
"cWtil_cjj11",
"cHWB_cjj11",

"cHd_cjj11",
"cHj1_cjj11",
"cHj3_cjj11",

"cjj38_cjj11",
"cju1_cjj11",
"clu_cjj11",
"cjd1_cjj11",
"cHWB_cjd1",

"cHd_cjd1",
"cHj1_cjd1",
"cHj3_cjd1",

"cjj38_cjd1",
"cju1_cjd1",
"clj3_clj1",
"cWtil_clj1",
"cHWB_clj1",
"cHWBtil_clj1",

"cHd_clj1",
"cHu_clj1",
"cHj1_clj1",
"cHj3_clj1",

"cjj38_clj1",
"cju1_clj1",
"clu_clj1",
"cjj11_clj1",
"cjd1_clj1",
"clj3_cld",
"cjj18_cld",
"cW_cld",
"cWtil_cld",
"cHWB_cld",
"cHWBtil_cld",

"cHd_cld",
"cHu_cld",
"cHj1_cld",
"cHj3_cld",

"cjj38_cld",
"cju1_cld",
"clu_cld",
"cjj11_cld",
"cjd1_cld",
"clj1_cld",
"clj3_cjj31",
"cjj18_cjj31",
"cW_cjj31",
"cWtil_cjj31",
"cHWB_cjj31",
"cHWBtil_cjj31",

"cHd_cjj31",
"cHu_cjj31",
"cHj1_cjj31",
"cHj3_cjj31",

"cjj38_cjj31",
"cju1_cjj31",
"clu_cjj31",
"cjj11_cjj31",
"cjd1_cjj31",
"clj1_cjj31",
"cld_cjj31",
]


B=list(set(list_A))
#print(B)
print(len(B))
es="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2025-12-25/1Dscans_floatr/"
#es="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2025-12-25/2Dscans_floatr/"
ops_smeft=["clj3","cjj18","cW","cWtil","cHWB","cHWBtil","cHd","cHu","cHj1","cHj3","cll1","cjj38","cju1","clu","cjj11","cjd1","clj1","cld","cjj31"] #,"cju8","cjd8"]
ops_eft=['cw','Odd_cw','Odd_c3w','c3w','cb']
print(len(os.listdir(es)))
for i in ops_smeft:
    if "impacts_2025-12-25_k_"+i+"_fullRun2.pdf" not in os.listdir(es):
        #print(i)
    #if "scan_"+i+".pdf" not in os.listdir(es):
        print("[\""+i+"\"]=\""+i.replace("_","\,")+"\"")
        
