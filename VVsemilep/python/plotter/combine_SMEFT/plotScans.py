import ROOT, os, sys
operators=['c3w','cHDD', 'cW', 'cHWB', 'cHWBtil', 'cHWtil', 'cHd', 'cHe', 'cHj1', 'cHj3', 'cHl1', 'cHl3', 'cHu', 'cWtil', 'ced', 'ceu', 'cje', 'cld', 'clj1', 'clj3', 'cll1', 'clu','Odd_cw','Odd_c3w','cw','c3w','cb']

eosdir="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans_Apr16/"
dateS="2025-04-15"
year="fullRun2"

lumis = {
    '2016APV'     : '19.5', #with HIPM /pre-vfp
    '2016'        : '16.8', #without HIPM
    '2017'        : '41.5',
    '2018'        : '59.8',
    'all'         : '19.5,16.8,41.5,59.8',
    'fullRun2'    : '138',
}
def drawSLatex(xpos,ypos,text,size):
    latex = ROOT.TLatex()
    latex.SetNDC()
    latex.SetTextAlign(12)
    latex.SetTextSize(size)
    latex.SetTextFont(42)
    latex.DrawLatex(xpos,ypos,text)


test=[]
for op in operators:
    f1=ROOT.TFile.Open(f"{eosdir}/{op}_{year}_{dateS}_statOnly.root")
    gr_stat=f1.Get("Main");
    #print(type(gr_stat))
    gr_stat.SetLineColor(8)
    f1.Close();
    f2=ROOT.TFile.Open(f"{eosdir}/{op}_{year}_{dateS}.root")
    gr=f2.Get("Main");     f2.Close();
    print(type(gr))
    test.append(gr)
    test.append(gr_stat)

    ROOT.gROOT.SetBatch()
    canv = ROOT.TCanvas('foo', 'bar', 800, 800)
    canv.cd()
    xmax = 2.5
    #print(type(gr))
    xmin=gr.GetXaxis().GetXmin()
    xmax=gr.GetXaxis().GetXmax()
    dummy = ROOT.TH1F('foo', '', 100,xmin,xmax)
    dummy.GetYaxis().SetRangeUser(0., 12)
    dummy.GetXaxis().SetTitle(gr.GetXaxis().GetTitle())
    dummy.GetYaxis().SetTitle(gr.GetYaxis().GetTitle())
    dummy.GetXaxis().SetRangeUser(xmin, xmax)
    dummy.GetYaxis().SetNdivisions(510)
    dummy.GetXaxis().SetNdivisions(510)
    dummy.GetYaxis().SetTitleOffset(1.2)
    ROOT.gStyle.SetOptStat(0)
    dummy.Draw('AXIS')

    mg = ROOT.TMultiGraph()
    mg.Add(gr)
    mg.Add(gr_stat)
    mg.Draw('l')
    x_frac = xmin + abs(0.05*(xmax-xmin))

    o_sigma = ROOT.TLine(xmin, 1, xmax, 1)
    o_sigma.SetLineStyle(2)
    o_sigma.SetLineWidth(2)
    o_sigma.SetLineColor(ROOT.kGray+2)
    t_sigma = ROOT.TLine(xmin, 3.84, xmax, 3.84)
    t_sigma.SetLineStyle(2)
    t_sigma.SetLineWidth(2)
    t_sigma.SetLineColor(ROOT.kGray+2)
    
    o_sigma.Draw("L same")
    t_sigma.Draw("L same")
    ois = ROOT.TLatex()
    ois.SetTextFont(42)
    ois.SetTextSize(0.03)
    ois.DrawLatex(x_frac, 1.05, '68%')
    tis = ROOT.TLatex()
    tis.SetTextFont(42)
    tis.SetTextSize(0.03)
    tis.DrawLatex(x_frac, 3.89, '95%')

    leg = ROOT.TLegend(0.65, 0.75, 0.75, 0.85)
    leg.SetTextSize(0.03)
    leg.AddEntry('NULL','Expected','')
    leg.AddEntry(gr, 'stat#oplussyst'  , 'l')
    leg.AddEntry(gr_stat, 'stat'  , 'l')
    leg.SetLineColor(ROOT.kWhite)
    leg.Draw('same')
    t2a = drawSLatex(0.1,0.92,"#bf{CMS} #it{Preliminary}",0.035);
    t3a = drawSLatex(0.66,0.92,"%s fb^{#minus1} (13 TeV)"%lumis[year],0.035);
    

    canv.Update();
    canv.Print(f"{eosdir}/{op}_{year}.png")
    canv.Print(f"{eosdir}/{op}_{year}.pdf")
    canv.Close();

