"""Read the committed outputs of the legacy MPCPy/JModelica runs.

Files live in results/case900_peak/ and are named after the run, for example
``Case900_C3_G_glo_sinint_ful_sininf_42_DRYCOLD_7``. The pickles were written
by Python 2.7 and need ``encoding="latin1"``.
"""

import ast
import pickle
from datetime import datetime, timedelta
from pathlib import Path

import pandas as pd

from .network import AREAS
from .structures import Config

REPO = Path(__file__).resolve().parents[2]
RUNS = REPO / "results" / "case900_peak"


def run_names():
    return sorted(p.name[len("Parameters_"):-len(".csv")] for p in RUNS.glob("Parameters_*.csv"))


def parse_run(name):
    """Configuration, start day (day of year) and training days of a run."""
    parts = name.split("_")
    cfg = Config.from_modelica_class("_".join(parts[1:7]))
    return cfg, int(parts[7]), int(parts[9])


def periods(start_day, train_days=7, test_days=7, year=2018):
    """Training and testing windows, as computed in GB_simulate.para_simu."""
    end_train = datetime(year, 1, 1) + timedelta(days=start_day - 1)
    return ((end_train - timedelta(days=train_days), end_train),
            (end_train, end_train + timedelta(days=test_days)))


def paper_name(key):
    """Paper name of a legacy parameter, e.g. r_iw1 -> R_i1, abs -> beta_sol."""
    fixed = {"abs": "beta_sol", "r_inf": "R_inf", "c_z": "C_z"}
    if key in fixed:
        return fixed[key]
    for old, new in (("r_iw", "R_i"), ("c_iw", "C_i"), ("r_w", "R_e"), ("c_w", "C_e")):
        if key.startswith(old):
            return new + key[len(old):]
    raise KeyError(f"unexpected parameter {key}")


def _to_paper(series, areas):
    """Rename legacy parameters; abs becomes beta_sol = abs * window area."""
    out = series.rename(paper_name)
    if "beta_sol" in out:
        out["beta_sol"] = out["beta_sol"] * areas["window"]
    return out


def parameters(name, areas=AREAS):
    """Identified parameters of a run in the paper's names."""
    legacy = pd.read_csv(RUNS / f"Parameters_{name}.csv", index_col="Name")["Value"]
    return _to_paper(legacy, areas)


def bounds(cfg, areas=AREAS):
    """Base values and (min, max) bounds of a configuration, from data/parameters/.

    These are the files the legacy runs read. Returns (base, bounds) with base a
    Series and bounds a dict of (min, max) tuples, both in the paper's names.
    """
    parts = cfg.modelica_class().split("_")
    stem = "_".join(parts[:3] + parts[-1:])    # e.g. C3_G_glo_sininf
    table = pd.read_csv(REPO / "data" / "parameters" / f"Parameters_{stem}.csv", index_col="Name")
    base = _to_paper(table["Value"], areas)
    lo = _to_paper(table["Minimum"], areas)
    hi = _to_paper(table["Maximum"], areas)
    return base, {p: (float(lo[p]), float(hi[p])) for p in base.index}


def _load(path):
    with open(path, "rb") as f:
        return pickle.load(f, encoding="latin1")


def trajectory(name, period):
    """Predicted and reference zone-air temperature, period 'train' or 'valid'."""
    est = _load(RUNS / f"{period}_{name}_Tdb_zone_est.pkl")
    mea = _load(RUNS / f"{period}_{name}_Tdb_zone_mea.pkl")
    return est.tz_localize(None), mea.tz_localize(None)


def rmse(name, period):
    """RMSE in K as stored by the pipeline, period 'training' or 'validation'."""
    return float(_load(RUNS / f"RMSE_{period}_{name}.pkl")["Tdb_zone"].iloc[0])


def starts(name):
    """The 21 starts of a run's multi-start search, from stats/.

    One row per start, with the solver message, objective J (K2.s),
    iterations and solver time (s). Start 20 began from the base values of
    data/parameters/; starts 0 to 19 began from Latin hypercube samples.
    """
    record = ast.literal_eval((RUNS / "stats" / f"global_estimate_data_{name}.txt").read_text())
    rows = [{"start": k, "message": v["Message"], "J": v["J"],
             "iterations": v["Iteration"], "seconds": v["Time"]}
            for k, v in record.items() if isinstance(k, int)]
    return pd.DataFrame(rows).set_index("start").sort_index()
