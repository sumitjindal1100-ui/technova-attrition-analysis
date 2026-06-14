"""Generate dashboard charts for TechNova attrition analysis.
Reads ../data/WA_Fn-UseC_-HR-Employee-Attrition.csv and writes PNGs into this folder.
"""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib as mpl

HERE = Path(__file__).parent
CSV  = HERE.parent / "data" / "WA_Fn-UseC_-HR-Employee-Attrition.csv"
df   = pd.read_csv(CSV)
df["Attr"] = (df["Attrition"] == "Yes").astype(int)

mpl.rcParams.update({
    "font.family": "DejaVu Sans",
    "axes.titlesize": 13, "axes.titleweight": "bold",
    "axes.spines.top": False, "axes.spines.right": False,
    "axes.edgecolor": "#666", "axes.labelcolor": "#333",
    "xtick.color": "#333", "ytick.color": "#333",
    "figure.facecolor": "white",
})
TEAL, GREY, RED = "#1f77b4", "#bbbbbb", "#d62728"

def pct(g): return 100 * g["Attr"].mean()

# 1. By department
fig, ax = plt.subplots(figsize=(8, 4))
d = df.groupby("Department").apply(pct).sort_values(ascending=False)
bars = ax.bar(d.index, d.values, color=[RED if v == d.max() else TEAL for v in d.values])
ax.set_title("Attrition rate by department")
ax.set_ylabel("Attrition rate (%)")
for b, v in zip(bars, d.values): ax.text(b.get_x()+b.get_width()/2, v+0.3, f"{v:.1f}%", ha="center", fontsize=10)
plt.tight_layout(); plt.savefig(HERE/"chart_by_department.png", dpi=140); plt.close()

# 2. By age group
order = ["18-24","25-34","35-44","45-54","55+"]
def age_bin(a):
    return "18-24" if a<25 else "25-34" if a<35 else "35-44" if a<45 else "45-54" if a<55 else "55+"
df["AgeGroup"] = df["Age"].map(age_bin)
fig, ax = plt.subplots(figsize=(8, 4))
d = df.groupby("AgeGroup").apply(pct).reindex(order)
bars = ax.bar(d.index, d.values, color=[RED if v == d.max() else TEAL for v in d.values])
ax.set_title("Attrition rate by age group"); ax.set_ylabel("Attrition rate (%)")
for b, v in zip(bars, d.values): ax.text(b.get_x()+b.get_width()/2, v+0.5, f"{v:.1f}%", ha="center", fontsize=10)
plt.tight_layout(); plt.savefig(HERE/"chart_by_age_group.png", dpi=140); plt.close()

# 3. By overtime — THE headline
fig, ax = plt.subplots(figsize=(6, 4))
d = df.groupby("OverTime").apply(pct).reindex(["No", "Yes"])
bars = ax.bar(d.index, d.values, color=[GREY, RED])
ax.set_title("Attrition rate by overtime status (headline finding)")
ax.set_ylabel("Attrition rate (%)"); ax.set_xlabel("Overtime")
for b, v in zip(bars, d.values): ax.text(b.get_x()+b.get_width()/2, v+0.6, f"{v:.1f}%", ha="center", fontsize=12, fontweight="bold")
plt.tight_layout(); plt.savefig(HERE/"chart_by_overtime.png", dpi=140); plt.close()

# 4. By tenure
def tenure_bin(y):
    return "0-1" if y<2 else "2-5" if y<6 else "6-10" if y<11 else "11-20" if y<21 else "20+"
df["TenureBand"] = df["YearsAtCompany"].map(tenure_bin)
order_t = ["0-1","2-5","6-10","11-20","20+"]
fig, ax = plt.subplots(figsize=(8, 4))
d = df.groupby("TenureBand").apply(pct).reindex(order_t)
ax.plot(d.index, d.values, marker="o", color=TEAL, linewidth=2.5)
ax.fill_between(d.index, d.values, alpha=0.15, color=TEAL)
ax.set_title("Attrition rate by tenure (years at company)")
ax.set_ylabel("Attrition rate (%)"); ax.set_xlabel("Years at company")
for x, v in zip(d.index, d.values): ax.text(x, v+1, f"{v:.1f}%", ha="center", fontsize=10)
plt.tight_layout(); plt.savefig(HERE/"chart_by_tenure.png", dpi=140); plt.close()

# 5. By job role — top offenders
fig, ax = plt.subplots(figsize=(8, 5))
d = df.groupby("JobRole").apply(pct).sort_values()
bars = ax.barh(d.index, d.values, color=[RED if v == d.max() else TEAL for v in d.values])
ax.set_title("Attrition rate by job role")
ax.set_xlabel("Attrition rate (%)")
for b, v in zip(bars, d.values): ax.text(v+0.3, b.get_y()+b.get_height()/2, f"{v:.1f}%", va="center", fontsize=9)
plt.tight_layout(); plt.savefig(HERE/"chart_by_job_role.png", dpi=140); plt.close()

# 6. Heatmap age × salary band
def sal_bin(s):
    return "<3K" if s<3000 else "3-5K" if s<=5000 else "5-8K" if s<=8000 else "8-12K" if s<=12000 else "12K+"
df["SalBand"] = df["MonthlyIncome"].map(sal_bin)
piv = df.pivot_table(index="AgeGroup", columns="SalBand", values="Attr", aggfunc="mean") * 100
piv = piv.reindex(index=order, columns=["<3K","3-5K","5-8K","8-12K","12K+"])
fig, ax = plt.subplots(figsize=(8, 4.5))
im = ax.imshow(piv.values, cmap="Reds", aspect="auto")
ax.set_xticks(range(piv.shape[1])); ax.set_xticklabels(piv.columns)
ax.set_yticks(range(piv.shape[0])); ax.set_yticklabels(piv.index)
ax.set_title("Attrition rate (%) — Age group × Salary band")
ax.set_xlabel("Salary band (monthly income)"); ax.set_ylabel("Age group")
for i in range(piv.shape[0]):
    for j in range(piv.shape[1]):
        v = piv.values[i, j]
        if not pd.isna(v):
            ax.text(j, i, f"{v:.0f}%", ha="center", va="center",
                    color="white" if v > 20 else "black", fontsize=10)
plt.colorbar(im, ax=ax, label="Attrition %")
plt.tight_layout(); plt.savefig(HERE/"heatmap_age_salary.png", dpi=140); plt.close()

# KPI numbers for the README
total   = len(df)
attr    = df["Attr"].sum()
rate    = 100 * df["Attr"].mean()
ot_rate = 100 * df[df["OverTime"]=="Yes"]["Attr"].mean()
no_rate = 100 * df[df["OverTime"]=="No"]["Attr"].mean()
avg_ten = df["YearsAtCompany"].mean()
print(f"Total: {total} | Attrited: {attr} | Rate: {rate:.2f}%")
print(f"OT rate: {ot_rate:.2f}% | non-OT rate: {no_rate:.2f}% | avg tenure: {avg_ten:.2f}")
print("Charts written to:", HERE)
