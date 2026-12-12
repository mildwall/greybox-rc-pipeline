"""Tables and figures for notebook 05: the paper's own results.

Ported from the analysis scripts behind the paper (the December 2025 round
of the owner's analysis): discussion_new_recommendation.py for Tables 4 and
5 and Fig. 13, analysis_weather.py for Fig. 7, parameter_analysis.py for
Fig. 8, analysis_timeseries_202512.py for Fig. 9, analysis_solver.py for
Figs. 10 and 11 and discussion_optimal_cross_scenario.py for Fig. 12. The
filters and the aggregation are kept as the scripts have them, quirks
included. What changed: the data come from the committed copies of the
public deposit (results/paper_ucl_rdr), from the derived file of test-week
sums and solver times (results/paper_derived, not part of the deposit) and,
for Figs. 7 and 9, from the weather file and the solar input committed in
data/; global R2 is computed from the sums instead of with scikit-learn;
one function per table or figure.
"""

import ast
import hashlib
from pathlib import Path

import matplotlib.dates as mdates
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from sklearn.ensemble import RandomForestRegressor
from sklearn.preprocessing import LabelEncoder

REPO = Path(__file__).resolve().parent.parent
DEPOSIT = REPO / "results" / "paper_ucl_rdr"
DERIVED = REPO / "results" / "paper_derived"
WEATHER = REPO / "data" / "weather" / "DRYCOLD.epw"
OTHER_INPUTS = REPO / "data" / "internal" / "OtherInputs_Case900_DRYCOLD_2.csv"
PEAK_STATS = REPO / "results" / "case900_peak" / "stats"

# Scenario names in the deposit's files, in the order of the analysis'
# data loader, with the column names of Table 4.
SCENARIOS = {
    "Baseline": "Case 900",
    "Case920": "Case 920",
    "Case600": "Case 600",
    "Case980": "Case 980",
    "Barcelona": "Case 900 (Bcn)",
    "London": "Case 900 (Lon)",
}
SET_1 = ["Baseline", "Case920", "Case600", "Case980"]

# Weeks the analysis leaves out of its statistics (data_loader.EXTREME_DAYS).
EXTREME_DAYS = {"Baseline": [342, 290], "Case920": [343, 207], "Case600": [60, 290],
                "Case980": [342, 290], "Barcelona": [31, 281], "London": [347, 232]}

# Labels of the design choices in the deposit's files.
N_Z, N_E, N_I = r"$n_\mathrm{z}$", r"$n_\mathrm{ext}$", r"$n_\mathrm{int}$"
WITH_INF, WITHOUT_INF = r"w/ $R_\mathrm{inf}$", r"w/o $R_\mathrm{inf}$"

# Legacy codes of the derived file mapped to those labels (data_loader.rename).
STRUCTURE = {"C1_E": "0C_0C", "C2_E": "1C_0C", "C3_E": "2C_0C", "C4_E": "3C_0C",
             "C2_G": "0C_1C", "C3_G": "1C_1C", "C4_G": "2C_1C", "C5_G": "3C_1C",
             "C21_G": "0C_2C", "C31_G": "1C_2C", "C41_G": "2C_2C", "C6_G": "3C_2C"}
SOLAR_NODE = {"sinzon": N_Z, "sinext": N_E, "sinint": N_I}
INFILTRATION = {"noinf": WITHOUT_INF, "sininf": WITH_INF}
SOLAR_INPUT = {"actrad": "Real", "glo": "GHI", "glodir": "GHI+DNI"}

RUN_KEYS = ["Scenario", "Model Complexity", "Radiative Input", "Solar Node",
            "Infiltration", "Start Day"]
CONFIG = ["Scenario", "External_C", "Internal_C", "Solar Node", "Infiltration",
          "Radiative Input"]

# Values printed in the paper (Energy and Buildings 357, 117139).
PAPER_TABLE_4 = pd.DataFrame(
    [["0.43 [0.98]", "0.37 [0.99]", "0.68 [0.97]", "0.59 [0.93]", "0.38 [0.98]", "0.39 [0.99]"],
     ["0.59 [0.96]", "0.51 [0.98]", "0.89 [0.95]", "1.00 [0.79]", "0.51 [0.96]", "0.71 [0.94]"],
     ["0.72 [0.94]", "0.62 [0.97]", "0.91 [0.95]", "0.85 [0.86]", "0.56 [0.95]", "0.56 [0.97]"],
     ["0.73 [0.94]", "0.47 [0.99]", "0.77 [0.96]", "0.80 [0.88]", "0.54 [0.95]", "0.55 [0.97]"],
     ["0.80 [0.92]", "0.51 [0.98]", "0.73 [0.97]", "1.08 [0.29]", "0.72 [0.89]", "0.75 [0.93]"],
     ["0.90 [0.90]", "0.61 [0.97]", "0.93 [0.95]", "1.06 [0.77]", "0.63 [0.93]", "0.67 [0.95]"],
     ["0.90 [0.90]", "0.62 [0.97]", "0.76 [0.96]", "0.76 [0.86]", "0.66 [0.92]", "0.73 [0.94]"],
     ["0.91 [0.90]", "0.66 [0.97]", "0.94 [0.94]", "1.17 [0.71]", "0.69 [0.91]", "0.84 [0.92]"],
     ["0.98 [0.88]", "0.91 [0.93]", "0.92 [0.95]", "0.80 [0.88]", "0.77 [0.89]", "1.03 [0.87]"]],
    index=["Optimal, D*_p", "(2, 1, $n_e$)", "(2, 0, $n_e$)", "(1, 1, $n_i$)", "(2, 1, $n_i$)",
           "(1, 1, $n_e$)", "(1, 2, $n_i$)", "(1, 2, $n_e$)", "(3, 0, $n_e$)"],
    columns=list(SCENARIOS.values()))

PAPER_TABLE_5 = pd.DataFrame(
    [["1.53 [0.47, 4.65]", "0.74 [-3.53, 0.99]", "7.1 [0.4, 136.3]"],
     ["0.77 [0.47, 1.57]", "0.93 [-0.13, 0.99]", "8.3 [1.1, 73.8]"],
     ["0.76 [0.47, 1.17]", "0.94 [0.29, 0.99]", "6.2 [1.6, 73.8]"],
     ["0.66 [0.47, 1.00]", "0.95 [0.79, 0.99]", "4.7 [1.6, 28.4]"],
     ["0.41 [0.37, 0.68]", "0.98 [0.93, 0.99]", "149.9 [73.6, 435.1]"]],
    index=["Baseline", "Plausible model", "Proper complexity", "Recommended structure",
           "Optimal structure"],
    columns=["RMSE (K)", "R2", "Time (min)"])

COLOURS = ["#1a80bb", "#ea801c", "#2ca02c", "#d62728", "#9467bd", "#8c564b"]
CM = 1 / 2.54
PAGE_WIDTH = 15.92 * CM

plt.rcParams.update({
    "font.size": 8,
    "axes.titlesize": 8,
    "axes.labelsize": 8,
    "xtick.labelsize": 8,
    "ytick.labelsize": 8,
    "legend.fontsize": 7,
    "mathtext.fontset": "dejavusans",
})


# Data

def check_md5(folder):
    """Size and MD5 of each file listed in folder/MD5SUMS.txt, against the list."""
    rows = []
    for line in (folder / "MD5SUMS.txt").read_text().splitlines():
        expected, name = line.split(maxsplit=1)
        data = (folder / name).read_bytes()
        actual = hashlib.md5(data).hexdigest()
        rows.append({"file": name, "bytes": len(data), "md5": actual,
                     "matches": actual == expected})
    return pd.DataFrame(rows)


def load_sums():
    """The derived file, with the deposit's labels added for joining."""
    sums = pd.read_csv(DERIVED / "test_week_sums.csv",
                       dtype={"Train Day": str, "Start Day": str})
    sums["Model Complexity"] = sums["Model Complexity"].map(STRUCTURE)
    sums["Solar Node"] = sums["Solar Node"].map(SOLAR_NODE)
    sums["Infiltration"] = sums["Infiltration"].map(INFILTRATION)
    sums["Radiative Input"] = sums["Radiative Input"].map(SOLAR_INPUT)
    return sums


def load_runs():
    """The paper's runs: test-week RMSE from the deposit, solver time and sums.

    combined_rmse_filtered.csv holds one row per run after the analysis'
    standard filter: 7 training days, no GHI+DNI input, and the two extreme
    weeks of each scenario left out. The derived file adds the solver time
    of all starts (Total_Time, s) and the test-week sums.
    """
    runs = pd.read_csv(DEPOSIT / "combined_rmse_filtered.csv",
                       dtype={"Train Day": str, "Start Day": str})
    sums = load_sums()[RUN_KEYS + ["Total_Time", "n", "sum_y", "sum_y2", "sse"]]
    runs = runs.merge(sums, on=RUN_KEYS, how="left", validate="one_to_one")
    runs["computation_time"] = runs["Total_Time"] / 60
    return runs


def global_r2(runs):
    """Global R2 (Eq. 7) of a set of runs, pooled over their test weeks."""
    n = runs["n"].sum()
    if n == 0:
        return np.nan
    sum_y, sum_y2, sse = runs["sum_y"].sum(), runs["sum_y2"].sum(), runs["sse"].sum()
    return 1 - sse / (sum_y2 - sum_y * sum_y / n)


# Comparison with the paper and the deposit

def printed(value, decimals):
    """A value as the analysis script prints it (f-string rounding)."""
    return float(f"{value:.{decimals}f}")


def compare_full(recomputed, reference):
    """Recomputed values against reference values, at full precision."""
    out = pd.DataFrame({"recomputed": recomputed, "reference": reference})
    out["difference"] = out["recomputed"] - out["reference"]
    return out


def compare_printed(items):
    """Recomputed values against values printed in the paper.

    items holds (name, recomputed value, printed value, decimals). The
    recomputed value is rounded as the analysis script prints it, so a
    difference means that the printed numbers differ.
    """
    rows = []
    for name, value, reference, decimals in items:
        shown = printed(value, decimals)
        rows.append({"value": name, "recomputed": value, "printed as": shown,
                     "reference": reference,
                     "difference": round(shown - reference, decimals)})
    return pd.DataFrame(rows).set_index("value")


def split_cell(text):
    """'0.59 [0.96]' or '1.53 [0.47, 4.65]' -> list of floats."""
    return [float(v) for v in text.replace("[", " ").replace("]", " ").replace(",", " ").split()]


def summarize(checks):
    """One row per check: how many values, how many differ, the largest difference."""
    rows = []
    for name, (table, kind) in checks.items():
        diff = table["difference"].abs()
        rows.append({"check": name, "against": kind, "values": len(table),
                     "differ": int((diff > 0).sum()), "largest |difference|": diff.max()})
    return pd.DataFrame(rows).set_index("check")


def differences(checks, causes):
    """Every difference found, with its likely cause.

    A printed value of the paper that differs is listed on its own. Values
    compared at full precision are listed per check, with the largest
    difference. causes maps a check, or (check, value), to a cause.
    """
    rows = []
    for name, (table, kind) in checks.items():
        differ = table[table["difference"].abs() > 0]
        if kind == "paper":
            for item, row in differ.iterrows():
                rows.append({"check": name, "value": item, "recomputed": row["recomputed"],
                             "reference": row["reference"], "difference": row["difference"],
                             "likely cause": causes.get((name, item),
                                                        causes.get(name, "cause not found"))})
        elif len(differ):
            rows.append({"check": name,
                         "value": f"{len(differ)} of {len(table)} values (largest shown)",
                         "recomputed": np.nan, "reference": np.nan,
                         "difference": differ["difference"].abs().max(),
                         "likely cause": causes.get(name, "cause not found")})
    return pd.DataFrame(rows)


def table_4_comparison(rmse, r2):
    """Each of the 108 values of Table 4 against the paper."""
    items = []
    for structure in rmse.index:
        for key, column in SCENARIOS.items():
            paper_rmse, paper_r2 = split_cell(PAPER_TABLE_4.loc[structure, column])
            items.append((f"{structure}, {column}, RMSE", rmse.loc[structure, key], paper_rmse, 2))
            items.append((f"{structure}, {column}, R2", r2.loc[structure, key], paper_r2, 2))
    return compare_printed(items)


def table_4_cells(comparison):
    """Table 4 cell by cell: recomputed, paper and difference of RMSE and R2."""
    names = comparison.index.str.rsplit(", ", n=2, expand=True)
    cells = comparison[["recomputed", "reference", "difference"]].set_axis(names)
    cells = cells.rename_axis(["structure", "scenario", "metric"]).rename(
        columns={"reference": "paper"}).unstack("metric")
    cells = cells.swaplevel(axis=1)[["RMSE", "R2"]]
    order = names.droplevel(2).unique()
    return cells.loc[order]


def table_5_comparison(values):
    """Each of the 45 values of Table 5 against the paper."""
    decimals = {"RMSE (K)": 2, "R2": 2, "Time (min)": 1}
    items = []
    for (name, metric), row in values.iterrows():
        printed_values = split_cell(PAPER_TABLE_5.loc[name, metric])
        for stat, reference in zip(["median", "min", "max"], printed_values):
            items.append((f"{name}, {metric}, {stat}", row[stat], reference, decimals[metric]))
    return compare_printed(items)


def table_5_cells(values, comparison):
    """Table 5 cell by cell: recomputed and printed values and their differences."""
    text = table_5_text(values)
    rows = []
    for name in text.index:
        for metric in text.columns:
            diffs = [comparison.loc[f"{name}, {metric}, {s}", "difference"]
                     for s in ("median", "min", "max")]
            rows.append({"approach": name, "metric": metric,
                         "recomputed": text.loc[name, metric],
                         "paper": PAPER_TABLE_5.loc[name, metric],
                         "difference": "{:+g} [{:+g}, {:+g}]".format(*diffs),
                         "median": values.loc[(name, metric), "median"],
                         "min": values.loc[(name, metric), "min"],
                         "max": values.loc[(name, metric), "max"]})
    return pd.DataFrame(rows).set_index(["approach", "metric"])


# Tables 4 and 5 and Fig. 13 (discussion_new_recommendation.py)

def plausible(runs):
    """Runs of the 'Plausible model' approach, the 'Filtered' set of the script.

    At least one envelope capacitance, solar gains not on the zone node, the
    solar gains of the reference simulation (Real), and an infiltration
    resistance; in Case 980 the models without one are kept instead.
    """
    infiltration = np.where(runs["Scenario"] == "Case980", WITHOUT_INF, WITH_INF)
    keep = ((runs["Radiative Input"] == "Real") & (runs["External_C"] != 0)
            & (runs["Solar Node"] != N_Z) & (runs["Infiltration"] == infiltration))
    return runs[keep]


def best_per_week(runs):
    """The run with the lowest test-week RMSE in each week (Eq. 8)."""
    return runs.loc[runs.groupby("Start Day")["validation"].idxmin()]


def target_configs():
    """The 3C-4C structures (N_e, N_i, n_sol) of Table 4, in the script's order.

    N_e from 1 to 3, N_i from 0 to 2 and N_e + N_i of 2 or 3, with solar gains
    on the envelope or the interior node. The script also lists (2, 0, n_i)
    and (3, 0, n_i), which have no interior node and therefore no runs.
    """
    return [(n_e, n_i, node) for n_e in range(1, 4) for n_i in range(3)
            if 2 <= n_e + n_i <= 3 for node in (N_E, N_I)]


def structure_label(n_e, n_i, node):
    return f"({n_e}, {n_i}, $n_{'e' if node == N_E else 'i'}$)"


def scenario_results(runs):
    """Mean RMSE, mean solver time and global R2 for each scenario and category.

    Port of analyze_scenario_recommendations. The categories are all runs
    (Ori.), the plausible runs (Art.), each Table 4 structure among the
    plausible runs, and the best plausible run of each week (Opt.). The time
    of Opt. is the time to identify every plausible run of a week, averaged
    over the weeks.
    """
    rows = []
    good = plausible(runs)
    for scenario in runs["Scenario"].unique():
        every = runs[runs["Scenario"] == scenario]
        cand = good[good["Scenario"] == scenario]
        best = best_per_week(cand)

        def add(category, part, time, r2):
            rmse = part["validation"].mean() if len(part) else np.nan
            rows.append({"scenario": scenario, "category": category, "rmse": rmse,
                         "time_min": time, "r2": r2})

        add("Ori.", every, every["computation_time"].mean(), np.nan)
        add("Art.", cand, cand["computation_time"].mean(), np.nan)
        for n_e, n_i, node in target_configs():
            part = cand[(cand["External_C"] == n_e) & (cand["Internal_C"] == n_i)
                        & (cand["Solar Node"] == node)]
            time = part["computation_time"].mean() if len(part) else np.nan
            add(structure_label(n_e, n_i, node), part, time, global_r2(part))
        add("Opt.", best, cand.groupby("Start Day")["computation_time"].sum().mean(),
            global_r2(best))
    return pd.DataFrame(rows)


def table_4(results):
    """Table 4: mean RMSE and global R2 per scenario, sorted by Case 900 RMSE."""
    rows = results[~results["category"].isin(["Ori.", "Art."])].dropna(subset=["rmse"])
    rows = rows.replace({"category": {"Opt.": "Optimal, D*_p"}})
    rmse = rows.pivot(index="category", columns="scenario", values="rmse")
    r2 = rows.pivot(index="category", columns="scenario", values="r2")
    order = rmse["Baseline"].sort_values().index
    columns = list(SCENARIOS)
    return rmse.loc[order, columns], r2.loc[order, columns]


def table_4_text(rmse, r2):
    """Table 4 as the paper prints it, 'RMSE [R2]'."""
    text = rmse.copy().astype(object)
    for row in rmse.index:
        for col in rmse.columns:
            text.loc[row, col] = f"{rmse.loc[row, col]:.2f} [{r2.loc[row, col]:.2f}]"
    return text.rename(columns=SCENARIOS)


def approach_groups(runs):
    """The five modelling approaches of Table 5, port of create_modeling_approach_summary.

    Each run gets the global R2 of its configuration over all weeks of its
    scenario. Returns the runs of each approach and the global R2 of the
    best plausible run of each week, one value per scenario.
    """
    r2 = runs.groupby(CONFIG).apply(global_r2, include_groups=False).rename("Global_R2")
    runs = runs.merge(r2.reset_index(), on=CONFIG, how="left")
    good = plausible(runs)
    total = good["External_C"] + good["Internal_C"]
    proper = good[good["External_C"].between(1, 3) & good["Internal_C"].between(0, 2)
                  & total.between(2, 3) & good["Solar Node"].isin([N_E, N_I])]
    recommended = good[
        ((good["External_C"] == 2) & (good["Internal_C"] == 1) & (good["Solar Node"] == N_E))
        | ((good["External_C"] == 2) & (good["Internal_C"] == 0) & (good["Solar Node"] == N_E))
        | ((good["External_C"] == 1) & (good["Internal_C"] == 1) & (good["Solar Node"] == N_I))]
    best = good.loc[good.groupby(["Scenario", "Start Day"])["validation"].idxmin()]
    best_r2 = [global_r2(best[best["Scenario"] == s]) for s in good["Scenario"].unique()]
    groups = {"Baseline": runs, "Plausible model": good, "Proper complexity": proper,
              "Recommended structure": recommended, "Optimal structure": best}
    return groups, best_r2, good


def table_5_values(runs):
    """The values behind Table 5: median, minimum and maximum of each metric.

    As in the script: the RMSE of each configuration is its mean over the
    weeks (for the optimal structure, the mean per scenario); the time is
    per run (for the optimal structure, the time to identify every plausible
    run of a week); R2 is the global R2 of each run's configuration, one
    value per run (for the optimal structure, one per scenario). The script
    calls the minimum and maximum 'p5' and 'p95' but computes the 0th and
    100th percentiles.
    """
    groups, best_r2, good = approach_groups(runs)
    out = {}
    for name, group in groups.items():
        if name == "Optimal structure":
            rmse = group.groupby("Scenario")["validation"].mean()
            time = good.groupby(["Scenario", "Start Day"])["computation_time"].sum()
            r2 = pd.Series(best_r2)
        else:
            rmse = group.groupby(CONFIG)["validation"].mean()
            time = group["computation_time"]
            r2 = group["Global_R2"]
        for metric, values in [("RMSE (K)", rmse), ("R2", r2), ("Time (min)", time)]:
            values = values.dropna()
            out[(name, metric)] = {"median": np.median(values),
                                   "min": np.percentile(values, 0),
                                   "max": np.percentile(values, 100),
                                   "n": len(values)}
    return pd.DataFrame(out).T


def table_5_text(values):
    """Table 5 as the paper prints it, 'median [min, max]'."""
    decimals = {"RMSE (K)": 2, "R2": 2, "Time (min)": 1}
    text = {}
    for (name, metric), row in values.iterrows():
        d = decimals[metric]
        text.setdefault(name, {})[metric] = (
            f"{row['median']:.{d}f} [{row['min']:.{d}f}, {row['max']:.{d}f}]")
    return pd.DataFrame(text).T[list(decimals)]


# Scenario labels of figure_13.csv.
FIG13_SCENARIOS = {"Baseline": "Case900", "Case920": "Case920", "Case600": "Case600",
                   "Case980": "Case980", "Barcelona": "Case900(Barcelona)",
                   "London": "Case900(London)"}
FIG13_PANELS = ["Baseline", "Case600", "Case920", "Case980", "Barcelona", "London"]


def figure_13_table(results):
    """The rows of figure_13.csv, rebuilt from the per-run data."""
    recommended = ["(2,1,$n_e$)", "(2,0,$n_e$)", "(1,1,$n_i$)"]
    table = results.dropna(subset=["rmse", "time_min"]).copy()
    table["Category"] = table["category"].str.replace(", ", ",")
    groups = {"Ori.": "Baseline", "Art.": "Filtered", "Opt.": "Optimal"}
    table["Group"] = [groups.get(c, "Recommended" if c in recommended else "Proper Order")
                      for c in table["Category"]]
    table["Scenario"] = table["scenario"].map(FIG13_SCENARIOS)
    table = table.rename(columns={"rmse": "RMSE", "time_min": "Time_min", "r2": "R2"})
    return table[["Scenario", "Category", "Group", "RMSE", "Time_min", "R2"]].reset_index(drop=True)


def plot_figure_13(table):
    """RMSE against solver time per scenario, as in Fig. 13 (log time axis).

    As in the script, the panels run Case 900, 600, 920, 980, Barcelona,
    London, and the plausible-model point (group Filtered) is not drawn.
    """
    styles = [("Baseline", "Baseline", "#A9A9A9", "o", 30),
              ("Proper Order", "Proper complexity", "#4682B4", "o", 30),
              ("Recommended", "Recommended structure", "#4682B4", "D", 45),
              ("Optimal", "Optimal structure", "#FF4500", "*", 60)]
    titles = {FIG13_SCENARIOS[key]: name for key, name in SCENARIOS.items()}
    fig, axes = plt.subplots(2, 3, figsize=(PAGE_WIDTH, PAGE_WIDTH * 0.8), sharey=True)
    panels = [FIG13_SCENARIOS[key] for key in FIG13_PANELS]
    for k, (ax, scenario) in enumerate(zip(axes.flat, panels)):
        part = table[table["Scenario"] == scenario]
        for group, label, colour, marker, size in styles:
            g = part[part["Group"] == group]
            ax.scatter(g["RMSE"], g["Time_min"], s=size, marker=marker, color=colour,
                       edgecolor="black", alpha=0.8, label=label)
        ax.set_yscale("log")
        ax.set_ylim(2, 250)
        ax.set_yticks([2, 5, 10, 25, 50, 100, 250])
        ax.set_yticklabels(["2", "5", "10", "25", "50", "100", "250"])
        ax.minorticks_off()
        ax.set_title(f"({'abcdef'[k]}) {titles[scenario]}")
        ax.set_xlabel("RMSE, test week (K)")
        if k % 3 == 0:
            ax.set_ylabel("Solver time (min, log scale)")
        ax.grid(True, alpha=0.3)
    handles, labels = axes.flat[0].get_legend_handles_labels()
    fig.legend(handles, labels, loc="lower center", ncol=4, frameon=False)
    fig.tight_layout(rect=(0, 0.05, 1, 1))
    return fig


# Fig. 7 (analysis_weather.py)

def read_epw(path=WEATHER):
    """Date, hour, outdoor dry-bulb temperature (degC) and GHI (W/m2) of an EPW file."""
    columns = {0: "Year", 1: "Month", 2: "Day", 3: "Hour",
               6: "Dry Bulb Temperature", 13: "Global Horizontal Radiation"}
    epw = pd.read_csv(path, skiprows=8, header=None, usecols=list(columns))
    return epw.rename(columns=columns)


def weekly_weather(epw):
    """Weekly means and their centred 4-week rolling means, as in Fig. 7.

    As in analysis_weather.py: every hour is dated in 2018, EPW hour h (1 to
    24) is placed at h - 1 o'clock, and the weeks end on Sundays.
    """
    time = pd.to_datetime(pd.DataFrame({"year": 2018, "month": epw["Month"],
                                        "day": epw["Day"], "hour": epw["Hour"] - 1}))
    variables = {"Dry Bulb Temperature": "(a) Average Temperature",
                 "Global Horizontal Radiation": "(b) Average GHI"}
    weekly = epw.set_index(time)[list(variables)].resample("W").mean()
    rows = []
    for column, name in variables.items():
        rows.append(pd.DataFrame({
            "Date": weekly.index.strftime("%Y-%m-%d"), "Variable": name,
            "Weekly_Mean": weekly[column].to_numpy(),
            "Smoothed_4week": weekly[column].rolling(4, center=True, min_periods=1)
                                            .mean().to_numpy()}))
    return pd.concat(rows, ignore_index=True)


def plot_figure_7(table):
    """Smoothed weekly outdoor temperature and GHI of the three locations."""
    fig, axes = plt.subplots(1, 2, figsize=(PAGE_WIDTH, PAGE_WIDTH / 2.2))
    panels = [("(a) Average Temperature", "Temperature (°C)"),
              ("(b) Average GHI", "Global horizontal irradiance (W/m²)")]
    for ax, (variable, ylabel) in zip(axes, panels):
        for colour, (location, part) in zip(COLOURS, table[table["Variable"] == variable]
                                                    .groupby("Location", sort=False)):
            ax.plot(pd.to_datetime(part["Date"]), part["Smoothed_4week"], color=colour,
                    linewidth=1.2, label=location)
        ax.set_xlim(pd.Timestamp(2018, 1, 1), pd.Timestamp(2018, 12, 31))
        ax.xaxis.set_major_locator(mdates.MonthLocator(bymonth=range(1, 13, 2)))
        ax.xaxis.set_major_formatter(mdates.DateFormatter("%b"))
        ax.set_title(variable)
        ax.set_ylabel(ylabel)
        ax.grid(True, alpha=0.3)
        ax.legend()
    fig.tight_layout()
    return fig


# Fig. 8 (parameter_analysis.py)

FIG8_FEATURES = {
    r"Number of Envelope Capacitances ($N_{\mathrm{e}}$)": "$N_e$",
    r"Number of Interior Capacitances ($N_{\mathrm{i}}$)": "$N_i$",
    "Solar Input Node": "$n_{sol}$",
    "Infiltration treatment": "$i_{inf}$",
    "Fidelity level of solar-radiation input": r"$\alpha_{rad}$",
}
FIG8_SCENARIOS = {"Case900": "Baseline", "Case600": "Case600", "Case920": "Case920",
                  "Case980": "Case980", "Case900\n(London)": "London",
                  "Case900\n(Barcelona)": "Barcelona"}
FIG8_COLUMNS = ["External_C", "Internal_C", "Solar Node_encoded", "Infiltration_encoded",
                "Radiative Input_encoded"]
FIG8_STATS = ["Mean", "Median", "Std", "Min", "Max", "Q1", "Q3", "IQR", "Count"]

# The script's replacements of category labels, in its order.
FIG8_RENAME = [
    ("External Wall", "Envelope"), ("external-wall", "Envelope"), ("ext_wall", "Envelope"),
    ("Internal Wall", "Interior"), ("internal-wall", "Interior"), ("int_wall", "Interior"),
    ("Internal Component", "Interior Component"), ("Internal Node", "Interior Node"),
    ("Internal Capacitance", "Interior Capacitance"),
    ("W_ext", r"$SM_{\mathrm{e}}$"), ("W_int", r"$SM_{\mathrm{i}}$"),
    ("T_ext", r"$T_{\mathrm{e}}$"), ("T_int", r"$T_{\mathrm{i}}$"),
    (r"n_{\mathrm{ext}}", "n_e"), (r"n_{\mathrm{int}}", "n_i"),
    (r"n_\mathrm{ext}", "n_e"), (r"n_\mathrm{int}", "n_i"),
    ("n_{ext}", "n_e"), ("n_{int}", "n_i"), ("n_ext", "n_e"), ("n_int", "n_i"),
]


def figure_8_forest(scenario_runs):
    """The script's random forest for one scenario: test-week RMSE from the five choices.

    The three labelled choices are coded 0, 1, 2 in the sorted order of
    their labels (LabelEncoder). 100 trees, random_state 42, all other
    settings at scikit-learn's defaults, fitted on every run of the scenario.
    """
    data = scenario_runs.dropna(subset=["External_C", "Internal_C", "Solar Node",
                                        "Infiltration", "Radiative Input", "validation"]).copy()
    encoders = {}
    for choice in ["Solar Node", "Infiltration", "Radiative Input"]:
        encoders[choice] = LabelEncoder()
        data[choice + "_encoded"] = encoders[choice].fit_transform(data[choice])
    X = data[FIG8_COLUMNS]
    model = RandomForestRegressor(n_estimators=100, random_state=42)
    model.fit(X, data["validation"])
    return model, X, encoders


def figure_8_category(column, label):
    """A category label as the script writes it."""
    for old, new in FIG8_RENAME:
        label = label.replace(old, new)
    if column == "Solar Node_encoded" and label.lower() in ("ext", "int"):
        label = {"ext": "Envelope", "int": "Interior"}[label.lower()]
    return label


def figure_8_predictions(runs):
    """The values behind each box of Fig. 8 (create_multi_scenario_box_plots).

    For each scenario, each design choice and each of its values, the
    choice is set to that value in every run of the scenario and the
    forest predicts the RMSE of every run: one box of predictions.
    """
    parts = []
    for label, scenario in FIG8_SCENARIOS.items():
        model, X, encoders = figure_8_forest(runs[runs["Scenario"] == scenario])
        for idx, (column, feature) in enumerate(zip(FIG8_COLUMNS, FIG8_FEATURES)):
            values = sorted(X.iloc[:, idx].unique())
            if column.endswith("_encoded"):
                encoder = encoders[column.removesuffix("_encoded")]
                categories = [encoder.classes_[int(v)] for v in values]
            else:
                categories = [str(v) for v in values]
            for value, category in zip(values, categories):
                X_set = X.copy()
                X_set.iloc[:, idx] = value
                parts.append(pd.DataFrame({"Scenario": label, "Feature": feature,
                                           "Category": figure_8_category(column, category),
                                           "RMSE": model.predict(X_set)}))
    return with_figure_8_labels(pd.concat(parts, ignore_index=True))


def figure_8_box_stats(predictions):
    """The statistics of each box, as the script writes figure_8_stats.csv."""
    rows = []
    for (scenario, feature, category), group in predictions.groupby(["Scenario", "Feature",
                                                                     "Category"]):
        rmse = group["RMSE"].values
        q1, q3 = np.percentile(rmse, 25), np.percentile(rmse, 75)
        rows.append({"Scenario": scenario, "Feature": feature, "Category": category,
                     "Mean": np.mean(rmse), "Median": np.median(rmse), "Std": np.std(rmse),
                     "Min": np.min(rmse), "Max": np.max(rmse), "Q1": q1, "Q3": q3,
                     "IQR": q3 - q1, "Count": len(rmse)})
    return with_figure_8_labels(pd.DataFrame(rows))


def with_figure_8_labels(frame):
    """Adds the paper's names of the choice, the scenario and the value."""
    frame = frame.copy()
    frame["choice"] = frame["Feature"].map(FIG8_FEATURES)
    frame["scenario"] = frame["Scenario"].map(FIG8_SCENARIOS)
    frame["value"] = frame["Category"].replace({N_Z: "$n_z$", WITH_INF: "w/ $R_{inf}$",
                                                WITHOUT_INF: "w/o $R_{inf}$"})
    return frame


def figure_8_stats():
    """figure_8_stats.csv, the deposit's statistics of each box."""
    return with_figure_8_labels(pd.read_csv(DEPOSIT / "figure_8_stats.csv",
                                            dtype={"Category": str}))


def compare_figure_8(recomputed, deposit):
    """Each statistic of each box against figure_8_stats.csv, at full precision."""
    keys = ["Scenario", "Feature", "Category"]
    both = deposit.merge(recomputed, on=keys, suffixes=("", "_recomputed"),
                         validate="one_to_one")
    parts = []
    for stat in FIG8_STATS:
        part = compare_full(both[f"{stat}_recomputed"].astype(float), both[stat].astype(float))
        part.insert(0, "statistic", stat)
        part.insert(0, "box", both["scenario"] + ", " + both["choice"] + " = " + both["value"])
        parts.append(part)
    return pd.concat(parts, ignore_index=True)


def raw_medians(runs):
    """Median test-week RMSE of the runs sharing each value of each design choice."""
    labels = runs.assign(
        n_sol=runs["Solar Node"].map({N_Z: "$n_z$", N_E: "$n_e$", N_I: "$n_i$"}),
        i_inf=runs["Infiltration"].map({WITH_INF: "w/ $R_{inf}$", WITHOUT_INF: "w/o $R_{inf}$"}))
    choices = [("$N_e$", "External_C"), ("$N_i$", "Internal_C"), ("$n_{sol}$", "n_sol"),
               ("$i_{inf}$", "i_inf"), (r"$\alpha_{rad}$", "Radiative Input")]
    parts = []
    for name, column in choices:
        values = labels[column].astype(str)
        per_scenario = labels.groupby([values, "Scenario"])["validation"].median().unstack()
        per_scenario["All six"] = labels.groupby(values)["validation"].median()
        per_scenario["runs"] = labels.groupby(values).size()
        per_scenario.index = pd.MultiIndex.from_product([[name], per_scenario.index],
                                                        names=["choice", "value"])
        parts.append(per_scenario)
    return pd.concat(parts)[list(SCENARIOS) + ["All six", "runs"]]


def plot_figure_8(predictions):
    """Boxes of the predictions, one panel per design choice.

    As in the script's seaborn boxplot, the whiskers reach the furthest
    prediction within 1.5 IQR of the box and outliers are not drawn.
    """
    order = list(FIG8_SCENARIOS.values())
    fig, axes = plt.subplots(5, 1, figsize=(PAGE_WIDTH, PAGE_WIDTH * 1.1), sharex=True)
    for k, (ax, choice) in enumerate(zip(axes, FIG8_FEATURES.values())):
        part = predictions[predictions["choice"] == choice]
        categories = sorted(part["Category"].unique())
        width = 0.8 / len(categories)
        for j, (category, colour) in enumerate(zip(categories, COLOURS)):
            rmse = part[part["Category"] == category].groupby("scenario")["RMSE"]
            boxes = [rmse.get_group(scenario).to_numpy() for scenario in order]
            positions = [i - 0.4 + width * (j + 0.5) for i in range(len(order))]
            ax.boxplot(boxes, positions=positions, widths=width * 0.9, patch_artist=True,
                       showfliers=False, manage_ticks=False,
                       boxprops={"facecolor": colour, "linewidth": 0.5},
                       medianprops={"color": "black", "linewidth": 0.8},
                       whiskerprops={"linewidth": 0.5}, capprops={"linewidth": 0.5})
            value = part.loc[part["Category"] == category, "value"].iloc[0]
            ax.plot([], [], "s", color=colour, label=value)
        ax.set_ylim(0, 3)
        ax.set_ylabel("RMSE (K)")
        ax.set_title(f"({'abcde'[k]}) {choice}", loc="left")
        ax.legend(loc="upper left", bbox_to_anchor=(1.01, 1), frameon=False)
        ax.grid(True, axis="y", alpha=0.3)
    axes[-1].set_xticks(range(len(order)))
    axes[-1].set_xticklabels([SCENARIOS[s].replace(" (", "\n(") for s in order])
    fig.tight_layout()
    return fig


# Fig. 9 (analysis_timeseries_202512.py)

def figure_9_weather(epw):
    """Outdoor temperature and GHI from 8 to 15 December, as the Fig. 9 script dates them.

    Unlike Fig. 7, EPW hour h is placed at h o'clock (hour 24 at midnight
    of the next day) and the file's own year is replaced by 2018.
    """
    time = pd.to_datetime(pd.DataFrame({"year": epw["Year"], "month": epw["Month"],
                                        "day": epw["Day"], "hour": epw["Hour"]}))
    time = time.map(lambda t: t.replace(year=2018))
    weather = epw.set_index(time)[["Dry Bulb Temperature", "Global Horizontal Radiation"]]
    return weather[(weather.index >= "2018-12-08") & (weather.index <= "2018-12-15")]


def figure_9_solar():
    """Solar gains of the reference simulation divided by 12, 8 to 15 December."""
    inputs = pd.read_csv(OTHER_INPUTS, parse_dates=["Time"], index_col="Time")
    sol = (inputs["sol_flo"] + inputs["sol_roo"] + inputs["sol_wal"]) / 12
    return sol[(sol.index >= "2018-12-08") & (sol.index <= "2018-12-15")]


FIG9_GROUPS = {r"$N_{\mathrm{e}}$ = 0": "$N_e$ = 0", r"$N_{\mathrm{e}}$ = 1": "$N_e$ = 1",
               r"$N_{\mathrm{e}}$ = 2": "$N_e$ = 2", r"$N_{\mathrm{i}}$ = 0": "$N_i$ = 0",
               r"$N_{\mathrm{i}}$ = 1": "$N_i$ = 1", r"$N_{\mathrm{i}}$ = 2": "$N_i$ = 2",
               "Air Node": "$n_z$", "Envelope": "$n_e$", "Interior": "$n_i$",
               "w/o R_inf": "w/o $R_{inf}$", "w/ R_inf": "w/ $R_{inf}$",
               "GHI Model": "GHI", "Actual Value": "Real"}
FIG9_COLOURS = {"GHI Model": COLOURS[1], "Actual Value": COLOURS[0]}


def plot_figure_9(table):
    """Median and 25th to 75th percentile band of the predictions, from figure_9.csv."""
    titles = {"a": "$N_e$", "b": "$N_i$", "c": "$n_{sol}$", "d": "$i_{inf}$",
              "e": r"$\alpha_{rad}$", "f": "Outdoor temperature and solar radiation"}
    table = table.assign(Time=pd.to_datetime(table["Time"], utc=True, format="ISO8601")
                         .dt.tz_localize(None))
    fig, axes = plt.subplots(6, 1, figsize=(PAGE_WIDTH, PAGE_WIDTH * 1.4), sharex=True)
    for ax, panel in zip(axes[:5], "abcde"):
        part = table[table["Panel"] == panel]
        for colour, (group, g) in zip(COLOURS, part.groupby("Group", sort=False)):
            colour = FIG9_COLOURS.get(group, colour)
            ax.plot(g["Time"], g["Median"], color=colour, linewidth=1,
                    label=FIG9_GROUPS.get(group, group))
            ax.fill_between(g["Time"], g["Q25"], g["Q75"], color=colour, alpha=0.25,
                            linewidth=0)
        ax.set_ylabel("$T_z$ (°C)")
        ax.set_ylim(12, 30)
    ax = axes[5]
    part = table[table["Panel"] == "f"]
    temp = part[part["Group"] == "Dry Bulb Temperature"]
    ax.plot(temp["Time"], temp["Value"], color="black", linewidth=1, label="$T_{out}$")
    ax.set_ylabel("$T_{out}$ (°C)")
    ax.set_ylim(-25, 20)
    solar = ax.twinx()
    ghi = part[part["Group"] == "Received Radiation (GHI)"]
    real = part[part["Group"] == "Received Radiation (Actual)"]
    solar.plot(ghi["Time"], ghi["Median"], color=COLOURS[1], linewidth=1, label="GHI")
    solar.fill_between(ghi["Time"], ghi["Q25"], ghi["Q75"], color=COLOURS[1], alpha=0.25,
                       linewidth=0)
    solar.plot(real["Time"], real["Value"], color=COLOURS[0], linewidth=1,
               linestyle=(0, (3, 1)), label="Real")
    solar.set_ylabel("Solar radiation (W)")
    solar.set_ylim(0, 990)
    lines = ax.get_lines() + solar.get_lines()
    ax.legend(lines, [line.get_label() for line in lines], loc="upper left",
              bbox_to_anchor=(1.12, 1), frameon=False)
    for ax, panel in zip(axes, "abcdef"):
        ax.set_title(f"({panel}) {titles[panel]}", loc="left")
        ax.grid(True, alpha=0.3)
        if panel != "f":
            ax.legend(loc="upper left", bbox_to_anchor=(1.01, 1), frameon=False)
    axes[-1].set_xlim(pd.Timestamp(2018, 12, 8), pd.Timestamp(2018, 12, 15))
    axes[-1].xaxis.set_major_formatter(mdates.DateFormatter("%b-%d"))
    fig.tight_layout()
    return fig


# Figs. 10 and 11 (analysis_solver.py)

def last_start_stats():
    """For each of the 232 committed runs: is optimization_stats the last start's?

    The legacy pipeline writes get_optimization_statistics() to
    optimization_stats_*.txt after the multi-start loop; the deposit's
    *_computational_cost.csv files hold these statistics for the paper's runs.
    """
    same = []
    for path in sorted(PEAK_STATS.glob("optimization_stats_*.txt")):
        stats = ast.literal_eval(path.read_text())
        record = path.with_name(path.name.replace("optimization_stats_", "global_estimate_data_"))
        starts = ast.literal_eval(record.read_text())
        last = starts[max(k for k in starts if isinstance(k, int))]
        same.append(tuple(stats[:4]) == (last["Message"], last["Iteration"], last["J"],
                                         last["Time"]))
    return pd.Series(same, dtype=bool)


def with_capacitances(runs):
    return runs.assign(Total_Capacitance=runs["External_C"].fillna(0)
                       + runs["Internal_C"].fillna(0) + 1)


def figure_10_stats(runs):
    """Test-week RMSE by number of capacitances N_C, Set 1 (London and Barcelona left out)."""
    set_1 = with_capacitances(runs[runs["Scenario"].isin(SET_1)])
    return set_1.groupby("Total_Capacitance")["validation"].agg(
        Min="min", Q1=lambda x: x.quantile(0.25), Median="median",
        Q3=lambda x: x.quantile(0.75), Max="max", Mean="mean")


def figure_11_stats(raw):
    """The statistics of figure_11_stats.csv, from the per-run rows of Fig. 11."""
    group = raw.groupby("Total_Capacitance")
    parts = [group["solve_rate"].agg(solve_rate_Mean="mean", solve_rate_Std="std",
                                     solve_rate_Count="count")]
    for column, prefix in [("optimal_rate", "optimal_rate"), ("Solve Time", "Solve_Time"),
                           ("elapsed_time", "elapsed_time")]:
        parts.append(group[column].agg(**{
            f"{prefix}_Min": "min", f"{prefix}_Q1": lambda x: x.quantile(0.25),
            f"{prefix}_Median": "median", f"{prefix}_Mean": "mean", f"{prefix}_Std": "std",
            f"{prefix}_Q3": lambda x: x.quantile(0.75), f"{prefix}_Max": "max"}))
    return pd.concat(parts, axis=1)


def boxes(ax, data, by, column):
    """One box of column per value of by; whiskers at 1.5 IQR, outliers not drawn."""
    groups = data.groupby(by)[column]
    ax.boxplot([g.to_numpy() for _, g in groups], tick_labels=[str(k) for k, _ in groups],
               showfliers=False, widths=0.6, patch_artist=True,
               boxprops={"facecolor": COLOURS[0], "linewidth": 0.8},
               medianprops={"color": "black", "linewidth": 0.8},
               whiskerprops={"linewidth": 0.8}, capprops={"linewidth": 0.8})


def plot_figure_10(runs):
    """Box plot of test-week RMSE against N_C, Set 1, outliers not drawn."""
    set_1 = with_capacitances(runs[runs["Scenario"].isin(SET_1)])
    fig, ax = plt.subplots(figsize=(PAGE_WIDTH / 2, PAGE_WIDTH / 2))
    boxes(ax, set_1, "Total_Capacitance", "validation")
    ax.set_xlabel("Number of capacitances $N_C$")
    ax.set_ylabel("RMSE, test week (K)")
    ax.grid(True, axis="y", alpha=0.3)
    fig.tight_layout()
    return fig


def plot_figure_11(raw):
    """Convergence rate, optimality rate and solver times against N_C, Set 1."""
    raw = raw.assign(solve_pct=raw["solve_rate"] * 100, optimal_pct=raw["optimal_rate"] * 100)
    fig, axes = plt.subplots(2, 2, figsize=(PAGE_WIDTH, PAGE_WIDTH * 0.85))
    means = raw.groupby("Total_Capacitance")["solve_pct"].mean()
    ax = axes[0, 0]
    ax.bar(range(len(means)), means.to_numpy(), color=COLOURS[0])
    for i, v in enumerate(means):
        ax.text(i, v + 0.1, f"{v:.1f}", ha="center", va="bottom", fontsize=7)
    ax.set_xticks(range(len(means)))
    ax.set_xticklabels(means.index)
    ax.set_ylim(90, 101.9)
    panels = [(axes[0, 1], "optimal_pct", "(b) Multi-start optimality rate (%)", (0, 105)),
              (axes[1, 0], "Solve Time", "(c) Solver time, best start (s)", (0, 110)),
              (axes[1, 1], "elapsed_time", "(d) Solver time, all starts (s)", (0, 3000))]
    for ax, column, title, ylim in panels:
        boxes(ax, raw, "Total_Capacitance", column)
        ax.set_title(title)
        ax.set_ylim(*ylim)
    axes[0, 0].set_title("(a) Convergence rate (%)")
    for ax in axes.flat:
        ax.set_xlabel("Number of capacitances $N_C$")
        ax.set_ylabel("")
        ax.grid(True, axis="y", alpha=0.3)
    fig.tight_layout()
    return fig


# Fig. 12 (discussion_optimal_cross_scenario.py)

def figure_12_runs(runs):
    """The best run of each week over all 116 configurations, Set 1."""
    best = [best_per_week(runs[runs["Scenario"] == s]) for s in SET_1]
    best = pd.concat(best, ignore_index=True)
    best["Solar Node"] = best["Solar Node"].replace({N_E: r"$n_{\mathrm{e}}$",
                                                     N_I: r"$n_{\mathrm{i}}$"})
    best["Start Day"] = best["Start Day"].astype(int)
    return best


def figure_12_stats(best):
    """Share of the weeks in which each value of each design choice was best."""
    names = {"External_C": "Envelope Capacitance (N_e)",
             "Internal_C": "Interior Capacitance (N_i)",
             "Solar Node": "Solar Node", "Infiltration": "Infiltration",
             "Radiative Input": "Radiative Input"}
    rows = []
    for column, name in names.items():
        counts = best[column].value_counts().sort_index()
        for value, count in counts.items():
            rows.append({"Parameter": name, "Category": str(value), "Count": count,
                         "Total": len(best), "Percentage": count / len(best) * 100})
    return pd.DataFrame(rows)


def plot_figure_12(stats):
    """Bars of the percentages, one panel per design choice."""
    titles = ["$N_e$", "$N_i$", "$n_{sol}$", "$i_{inf}$", r"$\alpha_{rad}$"]
    relabel = {r"$n_{\mathrm{e}}$": "$n_e$", r"$n_{\mathrm{i}}$": "$n_i$",
               WITH_INF: "w/ $R_{inf}$", WITHOUT_INF: "w/o $R_{inf}$"}
    fig, axes = plt.subplots(2, 3, figsize=(PAGE_WIDTH, PAGE_WIDTH / 1.5), sharey=True)
    for k, (ax, (name, part)) in enumerate(zip(axes.flat, stats.groupby("Parameter",
                                                                        sort=False))):
        bars = ax.bar([relabel.get(c, c) for c in part["Category"]], part["Percentage"],
                      color=COLOURS[:len(part)], edgecolor="black", linewidth=0.5)
        for bar in bars:
            ax.text(bar.get_x() + bar.get_width() / 2, bar.get_height() + 1,
                    f"{bar.get_height():.1f}%", ha="center", va="bottom", fontsize=7)
        ax.set_title(f"({'abcde'[k]}) {titles[k]}")
        ax.set_ylim(0, 105)
        ax.grid(True, axis="y", alpha=0.3)
    axes[0, 0].set_ylabel("Share of weeks (%)")
    axes[1, 0].set_ylabel("Share of weeks (%)")
    axes.flat[-1].axis("off")
    fig.tight_layout()
    return fig
