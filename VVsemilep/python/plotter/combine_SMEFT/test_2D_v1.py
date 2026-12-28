#!/usr/bin/env python3
import argparse
import ROOT
import os
import sys
from HiggsAnalysis.AnalyticAnomalousCoupling.utils.scan import scanEFT
nice_names={"cw" : "c_{W}^{HISZ}","cb":"c_{b}^{HISZ}", "c3w": "c_{WWW}^{HISZ}"}

def getLabel():

    tex = ROOT.TLatex(0.55, .92, "AnalyticAnomalousCoupling")
    tex.SetNDC()
    tex.SetTextSize(0.76 * 0.05)
    tex.SetTextFont(52)
    tex.SetTextColor(ROOT.kBlack)
    tex.SetTextAlign(31)

    return tex


def getLumi(lumi, energy=13):

    tex = ROOT.TLatex(0.944, .907, "{} ".format(lumi) +
                      "fb^{#minus 1}" + " ({} TeV)".format(energy))
    tex.SetNDC()
    tex.SetTextAlign(31)
    tex.SetTextFont(42)
    tex.SetTextSize(0.04)
    tex.SetLineWidth(2)

    return tex


def getCMS():

    tex = ROOT.TLatex(0.24, .905, "CMS")
    tex.SetNDC()
    tex.SetTextFont(61)
    tex.SetTextSize(0.05)
    tex.SetLineWidth(2)
    tex.SetTextAlign(31)

    return tex


def getPreliminary():

    tex = ROOT.TLatex(0.42, .905, "Preliminary")
    tex.SetNDC()
    tex.SetTextSize(0.76 * 0.05)
    tex.SetTextFont(52)
    tex.SetTextColor(ROOT.kBlack)
    tex.SetTextAlign(31)

    return tex


def getLSintersections (graphScan, val):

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


if __name__ == "__main__":

    parser = argparse.ArgumentParser(
        description='This script allows to draw different gif plots for profiled EFT Fits using AnalyticalAnomalousCoupling')

    parser.add_argument('-p', '--POI',   dest='POI',     help='POIs to be plotted, default is \"r\"',
                        required=False, default="r", type=str, nargs="+")
    parser.add_argument('-maxNLL', '--maxNLL',   dest='maxNLL',
                        help='Set the maximum of the NLL to be plotted, default is 5 (-2deltaNLL=10)', required=False, default=5, type=float)
    parser.add_argument('-o', '--output',   dest='output',
                        help='Path + filename + filetype for output. Default is scan.pdf', required=False, default="scan.pdf", type=str)
    parser.add_argument('-lumi', '--lumi',   dest='lumi',
                        help='Draw this luminosity on the pad', required=False, default="", type=str)
    parser.add_argument('-xlabel', '--xlabel',   dest='xlabel',
                        help='Fancy xlabel for the scan', required=False, default="", type=str)
    parser.add_argument('-ylabel', '--ylabel',   dest='ylabel',
                        help='Fancy ylabel for the scan', required=False, default="", type=str)
    parser.add_argument('-energy', '--energy',   dest='energy',
                        help='Draw this energy on the pad, default 13 TeV', required=False, default=13, type=float)
    parser.add_argument('-cms', '--cms',   dest='cms',     help='Add cms label on top left',
                        required=False, default=False, action="store_true")
    parser.add_argument('-preliminary', '--preliminary',   dest='preliminary',
                        help='Add preliminary label on top left', required=False, default=False, action="store_true")
    parser.add_argument('-isNuis', '--isNuis',   dest='isNuis',
                        help='Option for a 3d draw with 2 POI on x-y and -2DeltaNLL on z. Useful if x is POI and y is a nuisance', required=False, default=False, action="store_true")
    parser.add_argument('-others', '--others',   dest='others',
                        help='Other scans on the same POI with <file>:<color int>:<linestyle int>:<label>', required=False, default=[], nargs="+")
    parser.add_argument('-ml', '--main-label',   dest='main_label',
                        help='Main label for the plot. If not given no legend included', required=False, type=str)
    parser.add_argument('-ff', '--fileFormat',   dest='fileFormat',
                        help='The format for the output default is png and pdf', required=False, default=["png", "pdf"], nargs="+")
    parser.add_argument('-lh', '--hidelegend',   dest='hidelegend',
                        help='Do not plot the legend on the canvas', required=False, default=False, action="store_true")

    parser.add_argument('-hRx', '--histoRangeX',   dest='histoRangeX',
                        help='x axis ranges for 2D histogram', required=False, default=0.25, type=float)
    parser.add_argument('-hRy', '--histoRangeY',   dest='histoRangeY',
                        help='y axis ranges for 2D histogram', required=False, default=0.25, type=float)
    
    args, _ = parser.parse_known_args()

    if len(sys.argv) < 2:
        print("[ERROR] Usage python mkEFTScan.py <path_to_scan> -maxNLL (5) -lumi (\"\") -energy (13) -cms (False) -preliminary (False)")
        sys.exit(0)

    if len(args.POI) > 2:
        print("[ERROR] Specified {} operators to be plotted but only 2 are supported for plotting purposes".format(
            len(args.pois)))

    ROOT.gROOT.SetBatch(1)
    ROOT.gStyle.SetOptStat(0000)

    scan = sys.argv[1]

    if len(args.POI) == 1:
        pois = args.POI[0]
    else:
        pois = args.POI

    # 2d fits line styles for 68 and 95
    linestyle = [1, 7]

    scanUtil = scanEFT()
    scanUtil.setFile(scan)
    scanUtil.setTree("limit")
    scanUtil.setPOI(pois)
    scanUtil.setupperNLLimit(args.maxNLL)
    scanUtil.setNuisanceStyle(args.isNuis)

    gs = scanUtil.getScan()
    print('[%.2f'%getLSintersections (gs, 1)[0],'%.2f]'% getLSintersections (gs, 1)[-1],'more',' [%.2f'%getLSintersections (gs, 3.84)[0],'%.2f]'% getLSintersections (gs, 3.84)[-1])
    
    others = []
    labels = []
    if len(args.others) != 0:

        for file_, color_, line_, label_ in [i.split(":") for i in args.others]:
            scanUtil_ = scanEFT()
            scanUtil_.setFile(file_)
            scanUtil_.setTree("limit")
            scanUtil_.setPOI(pois)
            scanUtil_.setupperNLLimit(args.maxNLL)
            scanUtil_.setNuisanceStyle(args.isNuis)
            gs_ = scanUtil_.getScan()
            #gs_.SetLineWidth(4)
            #gs_.SetLineColor(int(color_))
            print(type(gs_))
            
            gs_.SetLineStyle(int(line_))
            if isinstance(pois, str):
                others.append(gs_)
                labels.append(label_)
            else:
                for levelIdx, _ in enumerate([68, 95]):
                    # if scan is not close then we will have different graphs
                    for graphIdx in range(len(scanUtil_.contours[levelIdx])):
                        scanUtil_.contours[levelIdx][graphIdx].SetLineStyle(linestyle[levelIdx])
                        #scanUtil_.contours[levelIdx][graphIdx].SetLineColor(int(color_))
                        scanUtil_.contours[levelIdx][graphIdx].SetLineWidth(3)
                others.append(scanUtil_.contours)
                labels.append(label_)

            # gs.Draw("L same")

    margins = 0.13
    
    if args.xlabel:
        if args.xlabel in nice_names.keys():
            xlabel=nice_names[args.xlabel]
            gs.GetXaxis().SetTitle(xlabel+ "/#Lambda^{2} [TeV^{-2}]")
        else:
            gs.GetXaxis().SetTitle(args.xlabel+ "/#Lambda^{2} [TeV^{-2}]")
    if args.ylabel:
        if args.ylabel in nice_names.keys():
            ylabel=nice_names[args.ylabel]
            gs.GetYaxis().SetTitle(ylabel+ "/#Lambda^{2} [TeV^{-2}]")
        else:
            gs.GetYaxis().SetTitle(args.ylabel + "/#Lambda^{2} [TeV^{-2}]")

    c = ROOT.TCanvas("c", "c", 1000, 1000)


    ROOT.gPad.SetFrameLineWidth(3)
    ROOT.gPad.SetRightMargin(0.05)
    ROOT.gPad.SetBottomMargin(margins)
    ROOT.gPad.SetLeftMargin(0.14)#margins)

    ROOT.gPad.SetTicks()


    if len(args.POI) == 2:

        exp = ROOT.TGraph()
        exp.SetPoint(0, 0, 0)
        exp.SetMarkerStyle(34)
        exp.SetMarkerSize(2)
        exp.SetMarkerColor(ROOT.kBlue)

        xl = pois[0]
        yl = pois[1]
        if args.xlabel:
            xl = args.xlabel+ "/#Lambda^{2} [TeV^{-2}]"
        if args.ylabel:
            yl = args.ylabel+ "/#Lambda^{2} [TeV^{-2}]"

        # gs.GetZaxis().SetTitle("-2 #Delta LL")
        # gs.GetZaxis().SetTitleOffset(0.8)
        h1 = ROOT.TH2D("h1","", 100, -1.0*args.histoRangeX, args.histoRangeX,100, -1.0*args.histoRangeY, args.histoRangeY)
        #h1.SetMaximum(120);
        h1.SetStats(0);
        
        gs.GetHistogram().GetZaxis().SetTitle("#minus2 #Delta lnL")
        gs.GetHistogram().GetZaxis().SetTitleOffset(1)
        gs.GetHistogram().GetZaxis().SetTitleSize(0.04)
        gs.GetHistogram().GetXaxis().SetRangeUser(-10,10)
        gs.GetHistogram().GetXaxis().SetTitle(xl)
        gs.GetHistogram().GetXaxis().SetTitleOffset(1.2)
        gs.GetHistogram().GetYaxis().SetRangeUser(-10,10)
        gs.GetHistogram().GetYaxis().SetTitle(yl)
        gs.GetHistogram().GetYaxis().SetTitleOffset(1.35)
        gs.GetHistogram().GetYaxis().SetTitleSize(0.075)
        gs.GetHistogram().GetXaxis().SetTitleSize(0.075)        
        gs.GetHistogram().GetXaxis().SetLabelSize(0.065)
        gs.GetHistogram().GetYaxis().SetLabelSize(0.065)
        gs.SetHistogram(h1);
#gr.Draw("A*")
        leg = ROOT.TLegend(0.2, 0.8, 0.35, 0.87)
        leg.SetNColumns(1);leg.SetFillColor(0);leg.SetFillStyle(0); leg.SetShadowColor(0);   leg.SetLineColor(0);
        leg.SetTextFont(42);        leg.SetBorderSize(0);   leg.SetTextSize(0.03);
        #        leg.AddEntry(exp, "SM", "P")
        
        leg1 = ROOT.TLegend(0.4, 0.8, 0.6, 0.87)
        #leg1.AddEntry("NULL","Observed","")
        leg1.SetNColumns(1);leg1.SetFillColor(0);leg1.SetFillStyle(0); leg1.SetShadowColor(0);   leg1.SetLineColor(0);
        leg1.SetTextFont(42);leg1.SetBorderSize(0);   leg1.SetTextSize(0.04);
        leg2 = ROOT.TLegend(0.65, 0.8, 0.85, 0.87)
        #leg2.AddEntry("NULL","Expected","")
        leg2.SetNColumns(1);leg2.SetFillColor(0);leg2.SetFillStyle(0); leg2.SetShadowColor(0);   leg2.SetLineColor(0);
        leg2.SetTextFont(42);leg2.SetBorderSize(0);   leg2.SetTextSize(0.04);

        if args.isNuis:
            gs.SetNpx(200)
            gs.SetNpy(200)

            hist = gs.GetHistogram().Clone("arb_hist")
            hist.GetXAxis().SetLimits(-10,20)
            hist.GetYAxis().SetLimits(-10,20)
            hist.GetXaxis().SetRangeUser(-10,10)
            hist.GetYaxis().SetRangeUser(-10,10)

            for i in range(hist.GetSize()):
                hist.SetBinContent(i+1, 0)

            for i in range(gs.GetN()):
                hist.Fill(gs.GetX()[i],  gs.GetY()[i],  gs.GetZ()[i] + 0.001)

            hist.GetXaxis().SetTitle(xl)
            hist.GetYaxis().SetTitle(yl)
            # hist.GetZaxis().SetTitle("-2 #Delta LL")

            hist.GetYaxis().SetTitleOffset(1.05)
            hist.GetXaxis().SetTitleOffset(1.1)
            # hist.GetZaxis().SetTitleOffset(0.8)

            hist.GetXaxis().SetTitleSize(0.075)
            hist.GetYaxis().SetTitleSize(0.075)

            hist.GetZaxis().SetRangeUser(0, float(args.maxNLL)+0.5)
            hist.GetXaxis().SetRangeUser(-10,10)
            hist.GetYaxis().SetRangeUser(-10,10)
            
            hist.SetTitle("")
            hist.Draw("colz")

            ROOT.gPad.Modified()
            ROOT.gPad.Update()

        elif len(args.others) > 0:  #others is expected main scan is observed

            # first of all, set the main 2d plot to white
            # all bin contents to 0
            for i in range(gs.GetHistogram().GetSize()):
                gs.GetHistogram().SetBinContent(i+1, 0)

            gs.GetXaxis().SetTitle(xl)
            gs.GetYaxis().SetTitle(yl)
            gs.GetXaxis().SetTitleSize(0.05)
            gs.GetYaxis().SetTitleSize(0.05)
            gs.GetYaxis().SetTitleOffset(1.25)
            gs.GetXaxis().SetTitleOffset(1.2)
            #gs.GetHistogram().GetYaxis().SetRangeUser(-0.2, 0.2)

            gs.GetHistogram().SetTitle("")
            gs.GetHistogram().GetXaxis().SetRangeUser(-10,10)
            gs.GetHistogram().GetYaxis().SetRangeUser(-10,10);
            hist_1 = gs.GetHistogram().Clone("arb_hist")
            hist_1.GetXaxis().SetRangeUser(-10,10)
            hist_1.GetYaxis().SetRangeUser(-10,10);

            gs.SetHistogram(hist_1);
            
            #gs.Draw("A*")
            # plot axes only
            gs.Draw("hist")

            # there are two levels 68 and 95 %
            # same color will be applied but
            # different linestyle
            minZ = 1e9
            bestX = 0
            bestY = 0
            gsObs=gs.Clone()
            for ip in range(gsObs.GetN()):
                x = gsObs.GetX()[ip]
                y = gsObs.GetY()[ip]
                z = gsObs.GetZ()[ip]
                if z < minZ:
                    minZ = z
                    bestX = x
                    bestY = y

            bestObs = ROOT.TGraph()
            
            bestObs.SetPoint(0, bestX, bestY)
            bestObs.SetMarkerStyle(24)
            bestObs.SetMarkerSize(2)
            bestObs.SetMarkerColor(ROOT.kRed)
            bestObs.Draw("P same")
            leg.AddEntry(bestObs, "Observed", "P")
            leg.AddEntry(exp, "Expected", "P")
            addOns=[]
            # first draw the main
            for idx, _ in enumerate([68, 95]):
                levelContours = scanUtil.contours[idx]
                # if scan is not close then we will have different graphs
                for graph in levelContours:
                    graph.SetLineStyle(linestyle[idx])
                    graph.SetLineColor(ROOT.kRed)
                    #graph.SetFillColorAlpha(int(color_+1),0.75)
                    #graph.SetLineColorAlpha(int(color_),0.75)
                    graph.SetLineWidth(3)
                    graph.Draw("L same")
                    g2 = graph.Clone("g2")
                    g2.SetLineColor(ROOT.kBlack)
                    if idx+1 not in addOns:
                        addOns.append(idx+1)
                        putiT=""
                        if idx==0: putiT="2.28"
                        else: putiT="5.99"
                        leg1.AddEntry(g2, "-2#Delta ln L < {putiT}".format(putiT=putiT), "L")
                        #leg1.AddEntry(graph, "Observed #pm {} s.d.".format(idx+1), "L")
                    else: continue
            addOns=[]
            colors={68:ROOT.kOrange+1,95:ROOT.kAzure+10}
            for other, label in zip(others, labels):
                for idx, b in enumerate([68,95]):
                    levelContours = other[idx]
                    # if scan is not close then we will have different graphs
                    for graph in levelContours:
                        graph.SetLineColor(ROOT.kBlue) #colors[b]) #ROOT.kBlue)#, 0.15)
                        graph.SetLineStyle(linestyle[idx])
                        graph.SetFillColor(ROOT.kBlue)#ROOT.kBlue)
                        graph.Draw("L same")
                        if idx+1 not in addOns:
                            addOns.append(idx+1)
                            putiT=""
                            if idx==0: putiT="2.28"
                            else: putiT="5.99"
                            #leg2.AddEntry(graph, "#minus2 #Delta lnL < {putiT}".format(putiT=putiT), "L")
                        else: continue
            exp.SetMarkerStyle(34)
            exp.SetMarkerSize(2)
            exp.SetMarkerColor(ROOT.kBlue)
            exp.Draw("P same")
            #gs_.Draw("P same")
            if not args.hidelegend:
                leg.Draw()
                leg1.Draw()
                leg2.Draw()
        else:

            for i in range(gs.GetHistogram().GetSize()):
                if (gs.GetHistogram().GetBinContent(i+1) == 0):
                    gs.GetHistogram().SetBinContent(i+1, 100)

            gs.GetXaxis().SetTitle(xl)
            gs.GetYaxis().SetTitle(yl)

            gs.GetYaxis().SetTitleOffset(1.75)
            gs.GetXaxis().SetTitleOffset(1.35)
            gs.GetZaxis().SetRangeUser(0, float(args.maxNLL))
            gs.GetHistogram().GetZaxis().SetRangeUser(0, float(args.maxNLL))

            gs.GetHistogram().SetTitle("")
            gs.GetHistogram().Draw("colz")
            gs.GetHistogram().GetXaxis().SetRangeUser(-10,10)
            gs.GetHistogram().GetYaxis().SetRangeUser(-10,10)
            # conts = ROOT.gROOT.GetListOfSpecials().FindObject("contours")
            # cont_graphs = [conts.At(i) for i in range(len(conts))]

            colors = [ROOT.kRed, ROOT.kRed]

            for i, item_ in enumerate(scanUtil.contours):
                # item_ here is a TList
                l = list(item_)
                for item in l:
                    try:
                        item.SetLineColor(colors[i])
                        item.SetLineStyle(linestyle[i])
                        item.SetLineWidth(2)
                        item.Draw("L same")
                    except:
                        continue
                # only add one legend entry, arbitrary
                if len(l) > 0:
                    leg.AddEntry(l[0], "#pm {} s.d.".format(i+1), "L")

            exp.Draw("P same")
            if not args.hidelegend:
                leg.Draw()

        c.Modified()
        c.Update()

    if not args.cms:
        tex = getLabel()
        tex.Draw()
    else:
        tex = getCMS()
        tex.Draw()
        if args.preliminary:
            tex2 = getPreliminary()
            tex2.Draw()

    if args.lumi:
        tex3 = getLumi(args.lumi)
        tex3.Draw()

    c.Draw()
    for ff_ in args.fileFormat:
        if ff_ == "root": continue
        c.Print(args.output + "." + ff_)

    if "root" in args.fileFormat:
        f = ROOT.TFile(args.output + ".root", "RECREATE")

        name = "Main" if not args.main_label else args.main_label
        gs.Write(name)

        for g, l in zip(others, labels):
            if hasattr(g, "Write"):
                g.Write(l)
            elif isinstance(g, list):
                for idx, level in enumerate([68, 95]):
                    levelContours = g[idx]
                    for graph in levelContours:
                        graph.Write(f"{l}_{level}")

        if len(args.POI) == 2:

            # first draw the main
            for idx, level in enumerate([68, 95]):
                levelContours = scanUtil.contours[idx]
                # if scan is not close then we will have different graphs
                for graph in levelContours:
                    graph.Write(name + "_" + str(level))

            for other, label in zip(others, labels):
                for idx, level in enumerate([68, 95]):
                    levelContours = other[idx]
                    # if scan is not close then we will have different graphs
                    for graph in levelContours:
                        graph.Write(label + "_" + str(level))        
