import json
import ROOT
import math
import sys, os
ROOT.gROOT.SetBatch(True)
ROOT.gStyle.SetOptStat(0)

# ----------------------------------
# Helper: classify nuisance
# ----------------------------------
def is_stat_nuisance(name):
    stat_patterns = [
        "prop_bin",
        "bin_",
        "autoMCStats",
        "stat"
    ]
    return any(pat in name for pat in stat_patterns)

# ----------------------------------
# Load impacts.json
# ----------------------------------
op=sys.argv[1]
input_dir="/eos/user/a/anmehta/www/VVsemilep/EFT_nllscans/2025-12-25/Unblinding/Impacts_v4/"
with open(f"{input_dir}/impacts_2025-12-25_k_{op}_fullRun2.json") as f:
    impacts = json.load(f)

params = impacts["params"]

# ----------------------------------
# Accumulators (quadrature sum)
# ----------------------------------
stat2 = 0.0
syst2 = 0.0
norm_bkg = 0.0
norm_WV=0.0
expt=0.0
theory=0.0
for p in params:
    #if p["name"] == "r":
        #continue

    impact = abs(p[f"impact_k_{op}"])

    if is_stat_nuisance(p["name"]):
        stat2 += impact * impact
    elif "norm" in p["name"]:
        norm_bkg += impact * impact
    elif p["name"]=="r":
        norm_WV += impact * impact
    elif any(x in  p["name"] for x in ["jes", "jer", "btag", "pileup", "trigger", "electron", "muon","eff","pmet","UnclusteredEn","scale_j","CMS_res","lumi","L1PreFiring"]):
        expt  += impact * impact
        print("expt", p["name"])
    elif any(x in  p["name"] for x in ["pdf", "qcdscales", "qcd", "PS", "fsr", "tune","CMS_top_pT_rwgt"]):
        theory+= impact * impact
        #print("theory", p["name"])
    else:
        print("unmatched", p["name"]) 

stat = math.sqrt(stat2)
expt = math.sqrt(expt)
theory = math.sqrt(theory)
norm_bkg = math.sqrt(norm_bkg)
norm_WV = math.sqrt(norm_WV)

poi_name=f"k_{op}"
poi = next(p for p in impacts["POIs"] if p["name"] == poi_name)
r_min, r_best, r_max = poi["fit"]

sigma_total = 0.5 * (r_max - r_min)

print(f"Total uncertainty on {poi_name}: {sigma_total:.5f}")


syst_sq=expt**2 + norm_bkg**2 + norm_WV**2 + theory**2
syst = math.sqrt(max(0.0, syst_sq))
print(f"Statistical impact: {stat:.4f}")
print(f"Systematic impact : {syst:.4f}")

sigma_datastat2 = sigma_total**2 - stat**2 - expt**2 - norm_bkg**2 - norm_WV**2 -theory**2
sigma_datastat = math.sqrt(max(0.0, sigma_datastat2))
print(f"Data statistical uncertainty: {sigma_datastat:.5f}")

# ----------------------------------
# Histogram with two bins
# ----------------------------------
h = ROOT.TH1F("h_grouped", "", 6, -0.5, 5.5)
h.SetBinContent(1, stat)
h.SetBinContent(2, expt)
h.SetBinContent(3, norm_bkg)
h.SetBinContent(4, norm_WV)
h.SetBinContent(5, sigma_datastat)
h.SetBinContent(6, theory)

h.GetXaxis().SetBinLabel(1, "MC Stat.")
h.GetXaxis().SetBinLabel(2, "Expt Syst.")
h.GetXaxis().SetBinLabel(3, "Bkg Norm.")
h.GetXaxis().SetBinLabel(4, "WV Norm.")
h.GetXaxis().SetBinLabel(5, "Data Stat.")
h.GetXaxis().SetBinLabel(6, "Theory")
# ----------------------------------
# Style
# ----------------------------------
h.SetFillColor(ROOT.kAzure + 7)
h.SetLineColor(ROOT.kAzure + 3)
h.SetBarWidth(0.6)
h.SetBarOffset(0.2)

h.GetYaxis().SetTitle(f"Impact on signal strength for {op}")
h.GetYaxis().SetTitleOffset(2.0)

# ----------------------------------
# Canvas
# ----------------------------------
c = ROOT.TCanvas("c", "Grouped impacts", 600, 600)
c.SetBottomMargin(0.15)
c.SetLeftMargin(0.15)

h.Draw("bar")

# ----------------------------------
# CMS label
# ----------------------------------
latex = ROOT.TLatex()
latex.SetNDC()
latex.SetTextFont(42)
latex.SetTextSize(0.04)
latex.DrawLatex(0.16, 0.92, "CMS Preliminary")
latex.DrawLatex(0.66, 0.92, "138 fb^{#minus1} (13 TeV)") #Impact on signal strength")

# ----------------------------------
# Save
# ----------------------------------
c.SaveAs(f"{input_dir}/impacts_{op}_stat_vs_syst.pdf")
c.SaveAs(f"{input_dir}/impacts_{op}_stat_vs_syst.png")
