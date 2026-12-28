import os,sys
import re 
op=sys.argv[1]
scantyp=sys.argv[2]
dS=sys.argv[3]
val={"Odd_c3w":0.8,"Odd_cw":0.8,"c3w":1.2,"cW":0.08,"clu":0.8,"cw":2.0,"cb":7.0,"cnb":2,"cHWB":3.0,"clj1":0.4,"cHD":0.3,"cHDD":3,"cHWBtil":2.6,"cHWtil":4, 'cHd':0.2, "cHe":1,"cHj1":0.08,"cHj3":0.1,"cHl1":3,"cHl3":3.0,"cHu":0.11,"cHG": 3,"cHe":3,"cWtil":0.1,"ced":4.0,"ceu":3.0,"cje":0.1,"cld":0.8,"clj3":0.38,"cll1":4.0,"cjd8":3,"cud8":1,"cud1":1,"cjj31":0.1,"cHGtil":3,"cju1":1.2,"cuu8":2,"cdd8":4,"cuu1":2,"cdd1":3,"cju8":3,"cGtil":3,"cjj38":0.2,"cjj11":0.25,"cjj18":0.72,"cG":3,"cjd1":1.2}

#dS="2025-12-25"

#for op in WCs:

fin=f'dc_{dS}_onelep_fullRun2{op}.json' #(f'dc_{dS}_onelep_fullRun2{op}.json'.format(where=infstring),'r+')
fout='test.json'
if "Odd" not in op:
    op1=op.split('_')[0]
    op2=op.split('_')[-1]
else:
    op1=op.split("_Odd_")[0]
    op2=op.split("_Odd_")[-1]
#print(op,val[op])

with open(fin, 'r') as f:
    lines = f.readlines()
lines[5] = re.sub('\d.*', str(str(val[op1])+","), lines[5])
lines[6] = re.sub('\d.*', str(val[op1]), lines[6])
if scantyp == "2":
    lines[9] = re.sub('\d.*', str(str(val[op2])+","), lines[9])
    lines[10] = re.sub('\d.*', str(val[op2]), lines[10])

with open(fout, 'w') as f:
    f.writelines(lines)
os.system(f'mv test.json  dc_{dS}_onelep_fullRun2{op}.json')

