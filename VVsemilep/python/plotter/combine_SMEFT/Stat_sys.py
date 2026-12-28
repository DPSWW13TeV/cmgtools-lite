#!/usr/bin/env python
# coding: utf-8

# In[112]:


import ROOT
import mplhep
import uproot
from glob import glob
import os
from array import array
#from printLimits_smeft import *
ROOT.gStyle.SetLineScalePS(3)
ROOT.gStyle.SetEndErrorSize(4)
ROOT.gROOT.SetBatch();
ROOT.gStyle.SetOptStat(0);    ROOT.gStyle.SetOptTitle(0)


def getobsgraph(n,x,y,ex1h,ex1l,ey1l,ey1h,Style):
    graph = ROOT.TGraphAsymmErrors(n,array('d',x),array('d',y),array('d',ex1l),array('d',ex1h),array('d',ey1l),array('d',ey1h))
    graph.SetFillStyle(0);
    graph.SetLineColor(Style);
    graph.SetLineWidth(2);
    graph.SetLineStyle(1);
    graph.SetMarkerStyle(20);
    graph.SetMarkerColor(Style);
    graph.SetMarkerSize(2);
    graph.SetLineColor(Style);
    graph.SetFillColor(0);
    return graph

# In[102]:
def drawSLatex(xpos,ypos,text,size):
    latex = ROOT.TLatex()
    latex.SetNDC()
    latex.SetTextAlign(12)
    latex.SetTextSize(size)
    latex.SetTextFont(42)
    latex.DrawLatex(xpos,ypos,text)

def getLSintersections (graphScan, val):

    #graphScan = loadScan(file, op)

    xings = []
    n = graphScan.GetN ()
    x = list(graphScan.GetX ())
    y = list(graphScan.GetY ())
    x, y = zip(*sorted(zip(x, y)))
    found = False

    for i in range(n):
        if (y[i] == val):
            xings.append(x[i])
            continue
        if i > 0:
            if ((y[i] - val) * (y[i-1] - val) < 0):
                xings.append(x[i-1] +  abs ((y[i-1] - val) * (x[i] - x[i-1]) / (y[i] - y[i-1])) )

    if len(xings) == 0:
        print("@ @ @ WARNING @ @ @: returning graph x-axis range limits")
        xings.append(graphScan.GetXaxis ().GetXmin ()) 
        xings.append(graphScan.GetXaxis ().GetXmax ())
    
    elif len(xings) == 1:
        if (xings[0] < 0):
            print("@ @ @ WARNING @ @ @: returning graph x-axis higher limit")
            xings.append(graphScan.GetXaxis().GetXmax ()) 
        else :
            print("@ @ @ WARNING @ @ @: returning graph x-axis lower limit")
            xings.append (xings[0])
            xings[0] = graphScan.GetXaxis ().GetXmin ()
            
    if len(xings) > 2:
        print("@ @ @ WARNING @ @ @: more than two intersections found, returning the first two")
        xings = xings[:2]

    return xings





def ConvertOptoLatex(op):    
    d = {
        "Odd_c3w": "$\mathcal{O}_{WWW\sim}$",
        "Odd_cw" : "$\mathcal{O}_{W\sim}$",
        "cw"     : "$\mathcal{O}_{W}$",
        "cb"     : "$\mathcal{O}_{B}$",
        "c3w"    : "$\mathcal{O}_{WWW}$",
        "cW"     : "$\mathcal{Q}_{W}$",
        "cWtil"  : "$\mathcal{Q}_{W\sim}$",
        "cHWB"   : "$\mathcal{Q}_{HWB}$",
        "cHWBtil": "$\mathcal{Q}_{HW\simB}$",
        "cHl3"   : "$\mathcal{Q}_{Hl}{(3)}$",
        "cHd"    : "$\mathcal{Q}_{Hd}$",
        "cHu"    : "$\mathcal{Q}_{Hu}$",
        "cHj1"   : "$\mathcal{Q}_{Hq}{(1)}$",
        "cHj3"   : "$\mathcal{Q}_{Hq}{(3)}$",
        "cll1"   : "$\mathcal{Q}_{ll}$",
        "cjj38"  : "$\mathcal{Q}_{Qq}{(3,8)}$",
        "cju1"   : "$\mathcal{Q}_{qu}{(1)}$",
        "clu"    : "$\mathcal{Q}_{lu}$",
        "clj3"   : "$\mathcal{Q}_{lq}{(3)}$",
        "cjj11"  : "$\mathcal{Q}_{qq}{(1)}$",
        "cjd1"   : "$\mathcal{Q}_{qd}{(1)}$",
        "clj1"   : "$\mathcal{Q}_{lq}{(1)}$",
        "cld"    : "$\mathcal{Q}_{ld}$",
        "cjj18"  : "$\mathcal{Q}_{qq}{(1,8)}$",
        "cjj31"  : "$\mathcal{Q}_{qq}{(3,1)}$",
#        "cju8"   : "$\mathcal{Q}_{qu}^{(8)}$",
#        "cjd8"   : "$\mathcal{Q}_{qd}^{(8)}$"
    }

    return d[op]


d = {
        "Odd_c3w": "$\mathcal{O}_{#tilde{WWW}$",
        "Odd_cw" : "$\mathcal{O}_{#tilde{W}$",
        "cw"     : "$\mathcal{O}_{W}$",
        "cb"     : "$\mathcal{O}_{B}$",
        "c3w"    : "$\mathcal{O}_{WWW}$",
        "cW"     : "$\mathcal{Q}_{W}$",
        "cWtil"  : "$\mathcal{Q}_{#tilde{W}}$",
        "cHWB"   : "$\mathcal{Q}_{HWB}$",
        "cHWBtil": "$\mathcal{Q}_{H#{W}B}$",
        "cHl3"   : "$\mathcal{Q}_{Hl}^{(3)}$",
        "cHd"    : "$\mathcal{Q}_{Hd}$",
        "cHu"    : "$\mathcal{Q}_{Hu}$",
        "cHj1"   : "$\mathcal{Q}_{Hq}^{(1)}$",
        "cHj3"   : "$\mathcal{Q}_{Hq}^{(3)}$",
        "cll1"   : "$\mathcal{Q}_{ll}$",
        "cjj38"  : "$\mathcal{Q}_{Qq}^{(3,8)}$",
        "cju1"   : "$\mathcal{Q}_{qu}^{(1)}$",
        "clu"    : "$\mathcal{Q}_{lu}$",
        "clj3"   : "$\mathcal{Q}_{lq}^{(3)}$",
        "cjj11"  : "$\mathcal{Q}_{qq}^{(1)}$",
        "cjd1"   : "$\mathcal{Q}_{qd}^{(1)}$",
        "clj1"   : "$\mathcal{Q}_{lq}^{(1)}$",
        "cld"    : "$\mathcal{Q}_{ld}$",
        "cjj18"  : "$\mathcal{Q}_{qq}^{(1,8)}$",
        "cjj31"  : "$\mathcal{Q}_{qq}^{(3,1)}$",
 #       "cju8"   : "$\mathcal{Q}_{qu}^{(8)}$",
 #       "cjd8"   : "$\mathcal{Q}_{qd}^{(8)}$"
    }




x = []
y = []
exl = []
exh = []
eyl = []
eyh = []


exl2 = []
exh2 = []
eyl2 = []
eyh2 = []

tex__ = []
dS="2025-12-25"
year="fullRun2"
eosdir="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2025-12-25/"
outdir=f"{eosdir}/summary/"
if outdir and not os.path.exists(outdir):
        os.system(f"mkdir -p {outdir}")
        os.system('cp /afs/cern.ch/user/a/anmehta/public/index.php {od}'.format(od=outdir))
#op_fullRun2_2025-04-23_split
sp_str="_"+year+"_"+dS+"_split.root"
all_files = glob(f"{eosdir}/*{sp_str}")
print(all_files)



for idx, f in enumerate(all_files):
    op = f.split("/")[-1].split(sp_str)[0]
    #print(f,op)
    scale=1
    if op not in d.keys():
        continue
    #print(f,op)
    if op in ["cHW","cje","clj1","cld","ced","ceu","cHu","cHj1","clu","cHd"] : scale=1
    if op in ["cb"]: scale=0.1
    if op in ["cW","cWtil","cHj3"] : scale=1
    print("opening",f)
    f__ = ROOT.TFile(f)
    stat = f__.Get("Stat")
    stat_sys = f__.Get("Stat+Sys")
    print(stat.GetN(),stat_sys.GetN())
    s__ = getLSintersections(stat, 1)
    ss__ = getLSintersections(stat_sys, 1)
    
    x.append(0) # expected always at 0
    y.append(idx)
    exl.append(abs(s__[0])*scale)
    exh.append(abs(s__[1])*scale)
    eyl.append(0)
    eyh.append(0)
    
    exl2.append(abs(ss__[0])*scale)
    exh2.append(abs(ss__[1])*scale)
    eyl2.append(0)
    eyh2.append(0)
    print("done")
    textit = ConvertOptoLatex(op)
    if scale != 1: textit = f"{scale}x{textit}"
    #tex= drawSpecialLatex(idx,textit)
    print("scaled")
    tex = ROOT.TLatex(3, idx, textit)
    tex.SetTextFont(52)
    tex.SetTextSize(0.025)
    tex.SetLineWidth(2)
    tex__.append(tex)
    
    #print(f"idx {idx} OP {op} Stat: {abs(s__[0])*scale} {abs(s__[1])*scale}, Stat+sys: {abs(ss__[0])*scale} {abs(ss__[1])*scale}")
    
    d[op] = {"stat": s__, "stat_sys": ss__}

    print("this",x)

x = array('f', x)
y = array('f', y)
exl = array('f', exl)
exh = array('f', exh)
eyl = array('f', eyl)
eyh = array('f', eyh)

exl2 = array('f', exl2)
exh2 = array('f', exh2)
eyl2 = array('f', eyl2)
eyh2 = array('f', eyh2)


# In[230]:


gs = ROOT.TGraphAsymmErrors(len(all_files),x,y,exl,exh,eyl,eyh)
gss = ROOT.TGraphAsymmErrors(len(all_files),x,y,exl2,exh2,eyl2,eyh2)
gs.SetMarkerStyle(8)
gs.SetMarkerSize(0.8)
gss.SetMarkerStyle(8)
gss.SetMarkerSize(0.8)
gss.SetMarkerColor(ROOT.kRed)
gss.SetLineColor(ROOT.kRed)
gs.SetLineWidth(2)
gss.SetLineWidth(2)
#gss.SetLineStyle(2)


# In[237]:


c = ROOT.TCanvas("c", "c", 800, 800)
pad = ROOT.TPad("pad", "20", 0.0, 0.0, 1.0, 1.0)
margins = 0.08

pad.SetRightMargin(0.03)
pad.SetLeftMargin(0.05)
pad.SetBottomMargin(0.11)
pad.SetTopMargin(0.08)
pad.SetFrameLineWidth(3)


#ONLY LEGEND
#leg = ROOT.TLegend(0.2, 0.96, 0.45, 0.7)
#leg.SetNColumns(1)
#leg.SetBorderSize(0)
#leg.SetTextSize(0.025)
# leg.SetHeader("x - y")
#leg.SetColumnSeparation(-0.2);


pad.Draw()



pad.cd()

frame_min_x = -3.5
frame_max_x = 5.5
frame_min_y = -0.5
#frame_max_y = 30.5
frame_max_y=(len(all_files))+3.5
dummy = ROOT.TH2F("dummy","",100,-1.5,5.5,5,-0.75,frame_max_y);
dummy.GetXaxis().SetTitle('Parameter Estimate')
dummy.GetXaxis().SetLabelSize(0.04);    dummy.GetXaxis().SetTitleSize(0.04);
dummy.GetXaxis().SetLabelFont(42);    dummy.GetXaxis().SetTitleFont(42);
dummy.GetXaxis().SetTitleOffset(1.02);    #1.02
dummy.GetYaxis().SetLabelOffset(10000.002); #0.002
dummy.GetYaxis().SetLabelFont(42);
dummy.GetYaxis().SetLabelSize(0.055);
dummy.GetYaxis().SetTitleSize(0.002);
dummy.GetYaxis().SetTitleOffset(0.27);
dummy.GetYaxis().SetTitleFont(42);
dummy.GetYaxis().SetNdivisions(000);
dummy.GetXaxis().SetTickLength(0.01);
dummy.GetZaxis().SetLabelFont(42);
dummy.GetZaxis().SetLabelSize(0.03);
dummy.GetZaxis().SetTitleSize(0.035);
dummy.GetZaxis().SetTitleFont(42);
dummy.GetYaxis().SetLabelFont(42);
dummy.SetLineColor(ROOT.kWhite);
dummy.Draw()



l = ROOT.TLine(0,frame_min_y, 0, len(all_files))

#frame = pad.DrawFrame(frame_min_x,frame_min_y, frame_max_x, frame_max_y)

l.SetLineColor(ROOT.kGray)
l.SetLineWidth(2)
l.SetLineStyle(3)

l.Draw()


#frame.GetXaxis().SetTitleSize(0.05)
#frame.GetXaxis().SetTitleOffset(0.85)
#frame.GetXaxis().SetTitle("Parameter Estimate")
    
# n = [ConvertOptoLatex(p) for p in poi]

gss.Draw("||")
gs.Draw("|| same")

gss.Draw("PE same")
gs.Draw("PE same")

for t in tex__:
    t.Draw()

t2a = drawSLatex(0.05,0.946,"#bf{CMS} #it{Preliminary}",0.045);
t3a = drawSLatex(0.66,0.946,"138 fb^{#minus1} (13 TeV)",0.045);    


cobs=[]; cy=[];cex3l=[];cex3h=[];cyerrobs=[];
cobs_1=[];


cobs.append(frame_min_x+3)
cex3l.append(0.5)
cex3h.append(0.5)
cyerrobs.append(0.0)
cy.append(frame_max_y-2)
cobs_1.append(frame_min_x+6.0)

graphcheat=getobsgraph(1,cobs,cy,cex3l,cex3h,cyerrobs,cyerrobs,ROOT.kBlack)
graphcheat.Draw('P')
graphcheat_1=getobsgraph(1,cobs_1,cy,cex3l,cex3h,cyerrobs,cyerrobs,ROOT.kRed)
graphcheat_1.Draw('P')


t7a = drawSLatex(0.3,0.87,"Stat",0.035);
t8a = drawSLatex(0.7,0.87,"Stat+Syst",0.035);

#leg = ROOT.TLegend(0.15, 0.8, 0.85, 0.88)
#leg.AddEntry(graphcheat, "Stat", "PE")
#leg.AddEntry(graphcheat_1, "Stat+Sys", "PE")
#leg.SetNColumns(2)
#leg.SetBorderSize(0)
#leg.SetTextSize(0.035)
#
#leg.Draw()
c.Draw()
c.SaveAs(f"{outdir}summary_stat_sys.pdf")
c.SaveAs(f"{outdir}summary_stat_sys.png")


# In[ ]:




#        "cW": "O_{W}",
#        "cHW": "O_{HW}",
#        "cHWB": "O_{HWB}",
#        "cHB": "O_{HB}",
#        "cHbox": "O_{Hbox}",
#        "cHDD": "O_{HD}",
#        "Odd_c3w": "O_{www~}",
#        "Odd_cw": "O_{W}",
#        "cHWB": "O_{HWB}",
#        "cw": "O_{w}",
#        "cb": "O_{b}",
#        "c3w": "O_{www}",
#        "clu": "O_{lu}",
#        "cW": "O_{W}",
#        "cld": "O_{ld}",
#        "clj1": "O_{lj1}",
#        "clj3": "O_{lj3}",
#        "cll1": "O_{ll1}",
#        "clj1": "O_{lj1}",
#        "cHj1": "O_{Hj1}",
#        "cHd": "O_{Hd}",
#        "cHDD": "O_{HDD}",
#        'cHd': "O_{Hd}",
#        "cHe": "O_{He}",
#        "cHj1": "O_{Hj1}",
#        "cHj3": "O_{Hj3}",
#        "cHl1": "O_{cHl1}",
#        "cHl3": "O_{cHl3}",
#        "cHu": "O_{Hu}",
#        "cWtil":"O_{W~}",
#        "ced": "O_{ed}",
#        "ceu": "O_{eu}",
#        "cje": "O_{je}",
#        "cHWBtil": "O_{HWB~}",
#        "cHWtil": "O_{HW~}" 
