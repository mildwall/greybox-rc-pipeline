"""Tables and figures for notebook 04.

Adapted from the analysis scripts used for the paper's figures: the metrics
of results/case900_data_peak/rmse_utils.py, the box plots behind Fig. 8, the
heat maps of median RMSE by structure, the prediction bands behind Fig. 9 and
the cost panels of Fig. 11. What changed: labels in the paper's notation, only
committed files are read, one function per figure, and R2 is computed directly
rather than through scikit-learn.
"""

from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import seaborn as sns

from greybox.structures import CLASS_PREFIX

REPO = Path(__file__).resolve().parent.parent
TABLES = REPO / "results" / "case900_data_peak"
OPEN_RUNS = REPO / "results" / "case900_open"

# Legacy codes in the run names, mapped to the paper's design choices.
STRUCTURE = {code: n for n, code in CLASS_PREFIX.items()}
SOLAR_NODE = {"sinzon": "$n_z$", "sinext": "$n_e$", "sinint": "$n_i$"}
SOLAR_INPUT = {"actrad": "Real", "glo": "GHI"}
INFILTRATION = {"noinf": "w/o $R_{inf}$", "sininf": "w/ $R_{inf}$"}

# Column, axis label and category order for each design choice.
CHOICES = [
    ("N_e", "$N_e$", [0, 1, 2, 3]),
    ("N_i", "$N_i$", [0, 1, 2]),
    ("n_sol", "$n_{sol}$", list(SOLAR_NODE.values())),
    ("i_inf", "$i_{inf}$", list(INFILTRATION.values())),
    ("alpha_rad", r"$\alpha_{rad}$", list(SOLAR_INPUT.values())),
]

COLOURS = ["#1a80bb", "#ea801c", "#2ca02c", "#d62728"]
CM = 1 / 2.54
PAGE_WIDTH = 15.92 * CM

plt.rcParams.update({
    "font.size": 9,
    "axes.titlesize": 9,
    "axes.labelsize": 9,
    "xtick.labelsize": 9,
    "ytick.labelsize": 9,
    "legend.fontsize": 8,
})


def metrics(est, mea):
    """RMSE, MBE, CV(RMSE), NMBE, R2 and range-normalized RMSE of one series.

    Both series are in kelvin. Only matching timestamps are compared, so an
    hourly prediction is scored against the 10-minute reference at the hour.
    CV(RMSE) and NMBE divide by the mean reference temperature in degC.
    """
    est, mea = est.align(mea, join="inner")
    err = est - mea
    rmse = np.sqrt((err ** 2).mean())
    mean_c = mea.mean() - 273.15
    return {
        "rmse": rmse,
        "mbe": err.mean(),
        "cvrmse": rmse / mean_c,
        "nmbe": err.mean() / mean_c,
        "r2": 1 - (err ** 2).sum() / ((mea - mea.mean()) ** 2).sum(),
        "rn_rmse": rmse / (mea.max() - mea.min()),
    }


def label(df):
    """Add the paper's design choices as columns, next to the legacy codes."""
    df = df.copy()
    n = df["Model Complexity"].map(STRUCTURE)
    df["N_e"] = n.str[0]
    df["N_i"] = n.str[1]
    df["N_C"] = df["N_e"] + df["N_i"] + 1
    df["n_sol"] = df["Solar Node"].map(SOLAR_NODE)
    df["i_inf"] = df["Infiltration"].map(INFILTRATION)
    df["alpha_rad"] = df["Radiative Input"].map(SOLAR_INPUT)
    df["start_day"] = df["Start Day"].astype(int)
    df["run"] = (df["Model Complexity"] + "_" + df["Radiative Input"] + "_"
                 + df["Solar Node"] + "_" + df["Internal Gain"] + "_"
                 + df["Infiltration"] + "_" + df["Start Day"])
    return df


def load_runs():
    """The 232 committed runs: labels, metrics and multi-start statistics.

    Reads df_time.pkl (stored predictions and reference data) and
    df_est_data.pkl (multi-start statistics) from results/case900_data_peak.
    """
    runs = pd.read_pickle(TABLES / "df_time.pkl")
    rows = []
    for _, run in runs.iterrows():
        row = {}
        for period, est, mea in [("train", "train_est", "train_mea"),
                                 ("valid", "valid_est", "valid_mea")]:
            scores = metrics(run[est]["Tdb_zone"], run[mea]["Tdb_zone"])
            row.update({f"{period}_{k}": v for k, v in scores.items()})
        rows.append(row)
    scores = pd.DataFrame(rows, index=runs.index)

    keys = ["Model Complexity", "Radiative Input", "Solar Node",
            "Internal Gain", "Infiltration", "Start Day"]
    stats = pd.read_pickle(TABLES / "df_est_data.pkl")
    stats = stats[keys + ["J_Best", "Time_Best", "Total_Time",
                          "solve_rate", "optimal_rate", "Message_Best"]]
    out = pd.concat([runs, scores], axis=1).merge(stats, on=keys, how="left")
    return label(out)


def plot_design_choices(df, value="valid_rmse", ylabel="RMSE, test week (K)",
                        ylim=(0, 5)):
    """One box plot per design choice, as in Fig. 8 of the paper."""
    fig, axes = plt.subplots(1, len(CHOICES), figsize=(PAGE_WIDTH, 6 * CM),
                             sharey=True)
    for ax, (col, name, order), letter in zip(axes, CHOICES, "abcde"):
        sns.boxplot(data=df, x=col, y=value, order=order, ax=ax,
                    color=COLOURS[0], width=0.6, linewidth=0.8,
                    flierprops=dict(marker="o", markersize=1.5, alpha=0.5))
        ax.set_title(f"({letter}) {name}")
        ax.set_xlabel("")
        ax.set_ylabel(ylabel if ax is axes[0] else "")
        ax.set_ylim(*ylim)
        ax.grid(True, axis="y", alpha=0.3)
    fig.tight_layout()
    return fig


def plot_structure_heatmaps(df, value="valid_rmse", vmin=0.5, vmax=2.0):
    """Median RMSE for each (N_e, N_i) against each other design choice."""
    df = df.assign(structure="(" + df["N_e"].astype(str) + ", "
                   + df["N_i"].astype(str) + ")")
    order = [f"({e}, {i})" for e in range(4) for i in range(3)]
    fig, axes = plt.subplots(1, 3, figsize=(PAGE_WIDTH * 0.8, 9 * CM))
    for k, (ax, (col, name, cols)) in enumerate(zip(axes, CHOICES[2:])):
        table = (df.pivot_table(values=value, index="structure", columns=col,
                                aggfunc="median")
                 .reindex(index=order, columns=cols))
        sns.heatmap(table, annot=True, fmt=".2f", cmap="summer", ax=ax,
                    vmin=vmin, vmax=vmax, cbar=k == 2,
                    cbar_kws={"label": "Median RMSE (K)"},
                    annot_kws={"color": "black", "fontsize": 7})
        ax.set_title(f"({'abc'[k]}) {name}")
        ax.set_xlabel("")
        ax.set_ylabel("($N_e$, $N_i$)" if k == 0 else "")
        if k:
            ax.set_yticklabels([])
    fig.tight_layout()
    return fig


def _bands(ax, runs, col, order, measured):
    """Median and interquartile band of the predictions for each choice."""
    for colour, choice in zip(COLOURS, order):
        group = runs[runs[col] == choice]
        if group.empty:
            continue
        pred = np.column_stack([r["Tdb_zone"].to_numpy() - 273.15
                                for r in group["valid_est"]])
        time = group["valid_est"].iloc[0].index
        q25, q50, q75 = np.percentile(pred, [25, 50, 75], axis=1)
        ax.plot(time, q50, color=colour, linewidth=1.2, label=str(choice))
        ax.fill_between(time, q25, q75, color=colour, alpha=0.2, linewidth=0)
    ax.plot(measured.index, measured - 273.15, "k--", linewidth=1,
            label="Reference")
    ax.grid(True, alpha=0.3)


def plot_test_week(df, start_day, weather=None):
    """Predicted zone-air temperature over the test week, as in Fig. 9.

    Each panel groups the runs by one design choice and shows the median
    prediction with the band between the 25th and 75th percentiles. The
    reference is the BESTEST simulation output the models were fitted to.
    With a weather table (columns T_out in K and I_ghi in W/m2), a last panel
    shows the outdoor temperature and the global horizontal irradiance.
    """
    runs = df[df["start_day"] == start_day]
    measured = runs["valid_mea"].iloc[0]["Tdb_zone"]
    n = len(CHOICES) + (weather is not None)
    fig, axes = plt.subplots(n, 1, figsize=(PAGE_WIDTH, 3.4 * n * CM),
                             sharex=True)
    for ax, (col, name, order), letter in zip(axes, CHOICES, "abcdef"):
        _bands(ax, runs, col, order, measured)
        ax.set_title(f"({letter}) {name}", loc="left")
        ax.set_ylabel("$T_z$ (°C)")
        ax.legend(loc="upper left", bbox_to_anchor=(1.01, 1), frameon=False)
    if weather is not None:
        ax = axes[-1]
        ax.plot(weather.index, weather["T_out"] - 273.15, color="k",
                linewidth=1, label="$T_{out}$ (°C)")
        ax.set_ylabel("$T_{out}$ (°C)")
        ax.set_title("(f) Weather", loc="left")
        ax.grid(True, alpha=0.3)
        ghi = ax.twinx()
        ghi.plot(weather.index, weather["I_ghi"], color=COLOURS[1],
                 linewidth=1, label="GHI (W/m²)")
        ghi.set_ylabel("GHI (W/m²)")
        lines = ax.get_lines() + ghi.get_lines()
        ax.legend(lines, [line.get_label() for line in lines],
                  loc="upper left", bbox_to_anchor=(1.16, 1), frameon=False)
    fig.autofmt_xdate()
    fig.tight_layout()
    return fig


def plot_cost(df, time_unit=60):
    """Convergence, optimality and solve time against N_C, as in Fig. 11."""
    panels = [
        ("solve_rate", "Converged starts (%)", 100),
        ("optimal_rate", "Starts reaching the best J (%)", 100),
        ("Time_Best", "Best start (min)", 1 / time_unit),
        ("Total_Time", "All 21 starts (min)", 1 / time_unit),
    ]
    fig, axes = plt.subplots(2, 2, figsize=(PAGE_WIDTH, 11 * CM),
                             sharex=True)
    for ax, (col, name, scale), letter in zip(axes.flat, panels, "abcd"):
        sns.boxplot(data=df.assign(y=df[col] * scale), x="N_C", y="y", ax=ax,
                    color=COLOURS[0], width=0.6, linewidth=0.8,
                    flierprops=dict(marker="o", markersize=1.5, alpha=0.5))
        ax.set_title(f"({letter}) {name}")
        ax.set_xlabel("$N_C$" if letter in "cd" else "")
        ax.set_ylabel("")
        ax.grid(True, axis="y", alpha=0.3)
    fig.tight_layout()
    return fig


def legacy_rates(starts, runs):
    """Convergence and optimality rates, counted as for the committed runs.

    rmse_utils.collect_global_estimate_data counts starts 1 to 20 and leaves
    out start 0, so each rate is out of 20. A start is optimal when it
    converged and its J is within 1% of the best J. A zero optimality rate is
    stored as 0.05.
    """
    keys = ["config", "start_day"]
    s = starts[starts["start"] > 0].merge(runs[keys + ["J"]], on=keys,
                                          suffixes=("", "_best"))
    ok = s["status"] == "Solve_Succeeded"
    near = ok & ((s["J"] - s["J_best"]).abs() <= 0.01 * s["J_best"].abs())
    grouped = s.assign(ok=ok, near=near).groupby(keys)
    rates = pd.DataFrame({"solve_rate": grouped["ok"].mean(),
                          "optimal_rate": grouped["near"].mean()})
    rates.loc[rates["optimal_rate"] == 0, "optimal_rate"] = 0.05
    return rates.reset_index()


def load_open(folder=OPEN_RUNS):
    """Results of the open runtime (scripts/identify_case900.py).

    The rates in runs.csv count all 21 starts. They are replaced here by
    rates counted the legacy way, so the two runtimes compare like for like.
    """
    runs = pd.read_csv(folder / "runs.csv")
    starts = pd.read_csv(folder / "starts.csv")
    runs = runs.drop(columns=["solve_rate", "optimal_rate"]).merge(
        legacy_rates(starts, runs), on=["config", "start_day"])
    runs["run"] = runs["config"] + "_" + runs["start_day"].astype(str)
    return runs


def compare(legacy, open_runs):
    """Legacy and open results side by side, one row per run."""
    keep = ["run", "N_e", "N_i", "N_C", "n_sol", "i_inf", "alpha_rad",
            "start_day", "J_Best", "train_rmse", "valid_rmse", "solve_rate",
            "optimal_rate", "Total_Time"]
    left = legacy[keep].rename(columns={
        "J_Best": "J_legacy", "train_rmse": "train_legacy",
        "valid_rmse": "test_legacy", "solve_rate": "solve_legacy",
        "optimal_rate": "optimal_legacy", "Total_Time": "seconds_legacy"})
    right = open_runs.rename(columns={
        "J": "J_open", "rmse_train": "train_open", "rmse_test": "test_open",
        "solve_rate": "solve_open", "optimal_rate": "optimal_open",
        "seconds": "seconds_open"})
    both = left.merge(right[["run", "J_open", "train_open", "test_open",
                             "solve_open", "optimal_open", "seconds_open"]],
                      on="run", how="inner")
    both["J_ratio"] = both["J_open"] / both["J_legacy"]
    both["test_diff"] = both["test_open"] - both["test_legacy"]
    return both


def plot_open_vs_legacy(both):
    """Test-week RMSE and best J of the two runtimes, one point per run."""
    fig, axes = plt.subplots(1, 2, figsize=(PAGE_WIDTH, 7 * CM))
    ax = axes[0]
    top = max(both["test_legacy"].max(), both["test_open"].max()) * 1.05
    ax.plot([0, top], [0, top], color="grey", linewidth=0.8)
    for colour, n in zip(COLOURS, sorted(both["N_e"].unique())):
        part = both[both["N_e"] == n]
        ax.scatter(part["test_legacy"], part["test_open"], s=8,
                   color=colour, label=f"$N_e$ = {n}")
    ax.set_xlabel("Legacy RMSE, test week (K)")
    ax.set_ylabel("Open RMSE, test week (K)")
    ax.set_title("(a) Test-week RMSE")
    ax.legend()
    ax.grid(True, alpha=0.3)

    ax = axes[1]
    np.random.seed(0)  # seaborn draws the jitter with np.random
    sns.stripplot(data=both, x="N_C", y="J_ratio", ax=ax, color=COLOURS[0],
                  size=4, jitter=0.15)
    ax.axhline(1, color="grey", linewidth=0.8)
    ax.set_xlabel("$N_C$")
    ax.set_ylabel("$J_{open}$ / $J_{legacy}$")
    ax.set_title("(b) Best objective")
    ax.grid(True, axis="y", alpha=0.3)
    fig.tight_layout()
    return fig
