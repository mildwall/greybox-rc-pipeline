"""Identify grey-box RC models on BESTEST Case 900 with the open Python runtime.

Runs every configuration of greybox.all_configs() (or a subset) on the two
peak weeks used by the legacy runs in results/case900_peak/, with the same
multi-start settings, and writes

    results/case900_open/runs.csv     one row per configuration and week
    results/case900_open/starts.csv   one row per start

Usage, from the repository root:

    python scripts/identify_case900.py --test          # the 28 runs committed in results/case900_open
    python scripts/identify_case900.py                 # all 116 x 2 weeks (hours)
    python scripts/identify_case900.py --starts 5 --only C3_G_glo_sinint_ful_sininf
    python scripts/identify_case900.py --workers 6
    python scripts/identify_case900.py --resume         # skip runs already written

The two files are rewritten after every finished run. A run whose state
estimation failed or in which no start converged is not written; the script
names it, does the other runs and ends with an error. The rates in runs.csv
count all 21 starts; notebook 04 recounts them as the legacy runs did
(starts 1 to 20).
"""

import argparse
import os
import sys
import time
from concurrent.futures import ProcessPoolExecutor, as_completed
from pathlib import Path

# One thread per process. The runs are already spread over processes, and
# extra BLAS or OpenMP threads only compete with them (twice the CPU time in
# a test). Set before NumPy is imported; worker processes inherit it.
for var in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ.setdefault(var, "1")

import pandas as pd                                  # noqa: E402

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))

from greybox import Config, all_configs              # noqa: E402
from greybox import identify as idf                  # noqa: E402
from greybox import legacy                           # noqa: E402
from greybox.inputs import case900_inputs            # noqa: E402

OUT = REPO / "results" / "case900_open"
START_DAYS = (42, 244)        # training ends on these days of 2018, as in the legacy runs
ONE_DAY = pd.Timedelta("1D")

# Subset: one configuration for each of the 12 RC structures (GHI input,
# solar gains on the zone node, with R_inf), plus the 4R3C and 7R6C models
# with solar gains on the interior node. Both weeks each: 28 runs.
STRUCTURES = [(n_e, n_i) for n_i in range(3) for n_e in range(4)]
TEST_SET = [Config(n_e, n_i).modelica_class() for n_e, n_i in STRUCTURES] + [
    "C3_G_glo_sinint_ful_sininf", "C6_G_glo_sinint_ful_sininf"]


def run_one(modelica_class, start_day, n_starts, seed):
    cfg = Config.from_modelica_class(modelica_class)
    (t0, t1), (v0, v1) = legacy.periods(start_day)
    base, bounds = legacy.bounds(cfg)
    prior = case900_inputs(t0 - ONE_DAY, t0)
    train = case900_inputs(t0, t1)

    began = time.perf_counter()
    best, results = idf.identify(cfg, train, prior, bounds, base, n_starts=n_starts, seed=seed)
    elapsed = time.perf_counter() - began

    x_train = idf.estimate_state(cfg, base[cfg.parameter_names()], prior)
    _, rmse_train = idf.rmse(cfg, best["theta"], train, x_train)
    x_test = idf.estimate_state(cfg, best["theta"], case900_inputs(v0 - ONE_DAY, v0))
    _, rmse_test = idf.rmse(cfg, best["theta"], case900_inputs(v0, v1), x_test)

    solved = [r for r in results if r["success"]]
    near_best = [r for r in solved if abs(r["J"] - best["J"]) <= 0.01 * abs(best["J"])]
    run = {
        "config": modelica_class, "start_day": start_day,
        "n_e": cfg.n_e, "n_i": cfg.n_i, "n_c": cfg.n_c,
        "solar_node": cfg.solar_node, "solar_input": cfg.solar_input,
        "infiltration": cfg.infiltration,
        "J": best["J"], "status": best["status"],
        "rmse_train": rmse_train, "rmse_test": rmse_test,
        "solve_rate": len(solved) / len(results), "optimal_rate": len(near_best) / len(results),
        "seconds": elapsed,
        **{f"theta_{p}": v for p, v in best["theta"].items()},
    }
    starts = [{"config": modelica_class, "start_day": start_day, "start": i,
               "J": r["J"], "status": r["status"], "iterations": r["iterations"],
               "seconds": r["seconds"]} for i, r in enumerate(results)]
    return run, starts


def save(runs, starts, out):
    out.mkdir(parents=True, exist_ok=True)
    order = ["config", "start_day"]
    pd.DataFrame(runs).sort_values(order).to_csv(out / "runs.csv", index=False)
    pd.DataFrame(starts).sort_values(order + ["start"]).to_csv(out / "starts.csv", index=False)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--starts", type=int, default=20, help="Latin Hypercube starts (plus the base values)")
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--test", action="store_true", help="run only the 28-run subset")
    parser.add_argument("--only", nargs="*", help="Modelica class names to run, e.g. C3_G_glo_sinint_ful_sininf")
    parser.add_argument("--out", type=Path, default=OUT)
    parser.add_argument("--resume", action="store_true", help="keep finished runs in --out and do the rest")
    args = parser.parse_args()

    classes = [c.modelica_class() for c in all_configs()]
    if args.test:
        classes = [c for c in classes if c in TEST_SET]
    if args.only:
        classes = [c for c in classes if c in args.only]
    jobs = [(c, day) for c in classes for day in START_DAYS]

    runs, starts = [], []
    if args.resume and (args.out / "runs.csv").exists():
        runs = pd.read_csv(args.out / "runs.csv").to_dict("records")
        starts = pd.read_csv(args.out / "starts.csv").to_dict("records")
        finished = {(r["config"], r["start_day"]) for r in runs}
        jobs = [job for job in jobs if job not in finished]
    print(f"{len(jobs)} identifications, {args.starts + 1} starts each, {args.workers} workers")

    failed = []
    with ProcessPoolExecutor(max_workers=args.workers) as pool:
        futures = {pool.submit(run_one, c, day, args.starts, args.seed): (c, day) for c, day in jobs}
        for done, future in enumerate(as_completed(futures), 1):
            try:
                run, run_starts = future.result()
            except RuntimeError as error:
                config, day = futures[future]
                failed.append(f"{config} day {day}")
                print(f"[{done}/{len(jobs)}] {config} day {day} FAILED: {error}", flush=True)
                continue
            runs.append(run)
            starts.extend(run_starts)
            save(runs, starts, args.out)
            print(f"[{done}/{len(jobs)}] {run['config']} day {run['start_day']}: "
                  f"train {run['rmse_train']:.3f} K, test {run['rmse_test']:.3f} K, {run['seconds']:.0f} s",
                  flush=True)

    if len(failed) < len(jobs):
        print(f"written to {args.out}")
    if failed:
        sys.exit(f"{len(failed)} of {len(jobs)} runs failed and are not in the results: " + ", ".join(failed))


if __name__ == "__main__":
    main()
