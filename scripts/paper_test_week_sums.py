"""Build results/paper_derived/test_week_sums.csv from the paper's processed tables.

The paper's global R2 (Eq. 7) pools the test-week series of many runs. The
public data deposit (doi:10.5522/04/30082495) holds the test-week RMSE of
every run but not the series, so it cannot give R2. This script keeps four
sums of each run's test-week series instead, from which the global R2 of
any set of runs follows exactly:

    SSE = sum of sse,  SST = sum of sum_y2 - (sum of sum_y)**2 / sum of n,
    R2 = 1 - SSE / SST

It also keeps the solver time of all starts of each run (Total_Time), which
the deposit does not hold per run either.

Inputs:
- the folder that holds the six scenario folders of the paper's analysis
  (full_data, case920_data, case600_data, case980_data,
  case900_barcelona_data, case900_london_data), each with df_time.pkl and
  df_est_data.pkl as written by the analysis' import_data.py;
- the deposit's combined_rmse_filtered.csv. Only the runs in it are kept, so
  the output adds no run that the deposit leaves out.

Usage, from the repository root:

    python scripts/paper_test_week_sums.py <source folder> <deposit file>
    python scripts/paper_test_week_sums.py <source folder> <deposit file> --out other.csv

where <deposit file> is results/paper_ucl_rdr/combined_rmse_filtered.csv.
"""

import argparse
from pathlib import Path

import pandas as pd

REPO = Path(__file__).resolve().parents[1]
OUT = REPO / "results" / "paper_derived" / "test_week_sums.csv"

# Scenario folders and the scenario names used in the deposit's files,
# in the order of the analysis' data loader.
SCENARIOS = {
    "full_data": "Baseline",
    "case920_data": "Case920",
    "case600_data": "Case600",
    "case980_data": "Case980",
    "case900_barcelona_data": "Barcelona",
    "case900_london_data": "London",
}

KEYS = ["Case", "Weather Location", "Model Complexity", "Radiative Input",
        "Solar Node", "Internal Gain", "Infiltration", "Train Day", "Start Day"]

# The deposit's labels for the codes of the processed tables, as in the
# analysis' data_loader.rename().
LABELS = {
    "Model Complexity": {"C1_E": "0C_0C", "C2_E": "1C_0C", "C3_E": "2C_0C", "C4_E": "3C_0C",
                         "C2_G": "0C_1C", "C3_G": "1C_1C", "C4_G": "2C_1C", "C5_G": "3C_1C",
                         "C21_G": "0C_2C", "C31_G": "1C_2C", "C41_G": "2C_2C", "C6_G": "3C_2C"},
    "Radiative Input": {"actrad": "Real", "glo": "GHI", "glodir": "GHI+DNI"},
    "Solar Node": {"sinzon": r"$n_\mathrm{z}$", "sinext": r"$n_\mathrm{ext}$",
                   "sinint": r"$n_\mathrm{int}$"},
    "Infiltration": {"noinf": r"w/o $R_\mathrm{inf}$", "sininf": r"w/ $R_\mathrm{inf}$"},
}
DEPOSIT_KEYS = ["Scenario", "Model Complexity", "Radiative Input", "Solar Node",
                "Infiltration", "Train Day", "Start Day"]


def first_column(series):
    """The stored series are one-column data frames (Tdb_zone, in K)."""
    return series.iloc[:, 0] if isinstance(series, pd.DataFrame) else series


def sums(est, mea):
    """n, sum of y, sum of y**2 and sum of squared errors over the test week.

    y is the reference zone-air temperature. As in the paper's analysis, the
    hourly prediction is aligned with the 10-minute reference by
    est.align(mea, join='inner'), so only the hours are compared.
    """
    est, mea = first_column(est).align(first_column(mea), join="inner")
    y = mea.to_numpy(dtype=float)
    err = est.to_numpy(dtype=float) - y
    return len(y), y.sum(), (y * y).sum(), (err * err).sum()


def scenario_table(folder, scenario):
    runs = pd.read_pickle(folder / "df_time.pkl")
    rows = [sums(est, mea) for est, mea in zip(runs["valid_est"], runs["valid_mea"])]
    table = pd.concat([runs[KEYS], pd.DataFrame(rows, index=runs.index,
                                                columns=["n", "sum_y", "sum_y2", "sse"])],
                      axis=1)

    est = pd.read_pickle(folder / "df_est_data.pkl")[KEYS + ["Total_Time"]]
    table = table.merge(est, on=KEYS, how="left", validate="one_to_one")
    unmatched = est.merge(runs[KEYS], on=KEYS, how="left", indicator=True)
    unmatched = unmatched[unmatched["_merge"] == "left_only"]
    if len(unmatched):
        days = sorted(int(d) for d in unmatched["Start Day"].unique())
        print(f"  {scenario}: {len(unmatched)} runs have solver statistics but no "
              f"stored series (start days {days}); they are left out")
    table.insert(0, "Scenario", scenario)
    return table


def deposit_runs(table, deposit):
    """True for each row of table that is a run of the deposit file."""
    keys = table[DEPOSIT_KEYS].astype(str)
    for column, labels in LABELS.items():
        keys[column] = keys[column].map(labels)
    runs = pd.read_csv(deposit, usecols=DEPOSIT_KEYS, dtype=str).drop_duplicates()
    found = keys.merge(runs, on=DEPOSIT_KEYS, how="left", indicator=True)["_merge"] == "both"
    if found.sum() != len(runs):
        raise ValueError(f"{len(runs) - found.sum()} runs of the deposit file have no sums")
    return found.to_numpy()


def build(source, deposit):
    tables = []
    for name, scenario in SCENARIOS.items():
        table = scenario_table(source / name, scenario)
        print(f"  {scenario}: {len(table)} runs")
        tables.append(table)
    table = pd.concat(tables, ignore_index=True)
    table["n"] = table["n"].astype(int)

    keep = deposit_runs(table, deposit)
    for scenario, dropped in table.loc[~keep].groupby("Scenario", sort=False):
        days = sorted(int(d) for d in dropped["Start Day"].unique())
        print(f"  {scenario}: {len(dropped)} runs are not in the deposit file "
              f"(start days {days}); they are left out")
    table = table.loc[keep]

    order = {s: i for i, s in enumerate(SCENARIOS.values())}
    table = table.assign(_s=table["Scenario"].map(order),
                         _d=table["Start Day"].astype(int))
    table = table.sort_values(["_s", "Model Complexity", "Radiative Input",
                               "Solar Node", "Infiltration", "_d"], kind="stable")
    table = table.drop(columns=["_s", "_d"]).reset_index(drop=True)

    if table[["n", "sum_y", "sum_y2", "sse", "Total_Time"]].isna().any().any():
        raise ValueError("missing values in the output")
    if table.duplicated(["Scenario"] + KEYS).any():
        raise ValueError("duplicate runs in the output")
    return table


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("source", type=Path,
                        help="folder holding the six scenario folders")
    parser.add_argument("deposit", type=Path,
                        help="the deposit's combined_rmse_filtered.csv")
    parser.add_argument("--out", type=Path, default=OUT)
    args = parser.parse_args()

    table = build(args.source, args.deposit)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    table.to_csv(args.out, index=False, lineterminator="\n")
    print(f"Wrote {len(table)} runs to {args.out.name}")
    print(f"Test-week samples per run: {sorted(int(n) for n in table['n'].unique())}")


if __name__ == "__main__":
    main()
