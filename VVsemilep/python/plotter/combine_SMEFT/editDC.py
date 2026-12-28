import os,sys
import re 
op=sys.argv[1]
yr=sys.argv[2]
dS=sys.argv[3] #"2025-12-25"
val={"Odd_c3w":0.6,"Odd_cw":3.0,"c3w":1,"cW":0.06,"clu":1.0,"cw":2,"cb":5.5,"cnb":2,"cHWB":4.0,"clj1":0.5,"cHD":0.3,"cHDD":3,"cHWBtil":4.0,"cHWtil":4, 'cHd':0.2, "cHe":1,"cHj1":0.2,"cHj3":0.2,"cHl1":3,"cHl3":2.0,"cHu":0.2,"cHG": 3,"cHe":3,"cWtil":0.08,"ced":4.0,"ceu":3.0,"cje":0.1,"cld":1.4,"clj3":1.0,"cll1":10.0,"cjd8":3,"cud8":1,"cud1":1,"cjj31":0.08,"cHGtil":3,"cju1":1,"cuu8":2,"cdd8":4,"cuu1":2,"cdd1":3,"cju8":3,"cGtil":3,"cjj38":0.08,"cjj11":0.3,"cjj18":0.9,"cG":3,"cjd1":1}



#for op in WCs:

fin=f'dc_{dS}_onelep_{yr}{op}.json' #(f'dc_{dS}_onelep_${yr}{op}.json'.format(where=infstring),'r+')
fout='test.json'
print(op,val[op])
with open(fin, 'r') as f:
    lines = f.readlines()
lines[5] = re.sub('\d.*', str(str(val[op]*3)+","), lines[5])
lines[6] = re.sub('\d.*', str(val[op]*3), lines[6])
with open(fout, 'w') as f:
    f.writelines(lines)
os.system(f'mv test.json  dc_{dS}_onelep_{yr}{op}.json')

