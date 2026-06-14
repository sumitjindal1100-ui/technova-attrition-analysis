"""Compute all aggregations the interactive dashboard needs and write to dashboard_data.json.
Run after any CSV update."""
import json
from pathlib import Path
import pandas as pd

HERE = Path(__file__).parent
CSV  = HERE.parent / "data" / "WA_Fn-UseC_-HR-Employee-Attrition.csv"
df   = pd.read_csv(CSV)
df["Attr"] = (df["Attrition"] == "Yes").astype(int)

def by(col, order=None):
    g = df.groupby(col).agg(headcount=("Attr","size"), rate=("Attr","mean")).reset_index()
    g["rate"] = (g["rate"] * 100).round(2)
    if order: g = g.set_index(col).reindex(order).reset_index()
    return {"labels": g[col].tolist(), "rates": g["rate"].tolist(), "headcount": g["headcount"].tolist()}

def age_bin(a): return "18-24" if a<25 else "25-34" if a<35 else "35-44" if a<45 else "45-54" if a<55 else "55+"
def tenure_bin(y): return "0-1" if y<2 else "2-5" if y<6 else "6-10" if y<11 else "11-20" if y<21 else "20+"
def sal_bin(s): return "<3K" if s<3000 else "3-5K" if s<=5000 else "5-8K" if s<=8000 else "8-12K" if s<=12000 else "12K+"

df["AgeGroup"]   = df["Age"].map(age_bin)
df["TenureBand"] = df["YearsAtCompany"].map(tenure_bin)
df["SalBand"]    = df["MonthlyIncome"].map(sal_bin)

# heatmap
heat_order_age = ["18-24","25-34","35-44","45-54","55+"]
heat_order_sal = ["<3K","3-5K","5-8K","8-12K","12K+"]
piv = df.pivot_table(index="AgeGroup", columns="SalBand", values="Attr", aggfunc="mean") * 100
piv = piv.reindex(index=heat_order_age, columns=heat_order_sal).round(1).fillna(0)

data = {
    "kpis": {
        "headcount": int(len(df)),
        "attrited": int(df["Attr"].sum()),
        "overall_rate": round(100*df["Attr"].mean(), 2),
        "avg_tenure": round(df["YearsAtCompany"].mean(), 2),
        "ot_rate": round(100*df[df["OverTime"]=="Yes"]["Attr"].mean(), 2),
        "no_ot_rate": round(100*df[df["OverTime"]=="No"]["Attr"].mean(), 2),
    },
    "department":  by("Department"),
    "age_group":   by("AgeGroup", order=heat_order_age),
    "overtime":    by("OverTime", order=["No","Yes"]),
    "tenure":      by("TenureBand", order=["0-1","2-5","6-10","11-20","20+"]),
    "job_role":    by("JobRole"),
    "salary_band": by("SalBand", order=heat_order_sal),
    "heatmap": {
        "age_groups":   heat_order_age,
        "salary_bands": heat_order_sal,
        "values":       piv.values.tolist(),
    },
}

OUT = HERE / "dashboard_data.json"
OUT.write_text(json.dumps(data, indent=2))
print(f"Wrote {OUT}")
print(f"Overall: {data['kpis']['overall_rate']}% | OT: {data['kpis']['ot_rate']}% vs {data['kpis']['no_ot_rate']}%")
