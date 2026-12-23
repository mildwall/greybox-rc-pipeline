"""Compare the open runtime with the committed legacy runs.

Two checks for each stored prediction (232 runs, training and test week):

1. Model equations. The legacy files keep the zone-air temperature only, so
   the start values of the other nodes are unknown. The prediction is linear
   in them, so they are fitted to the stored prediction by least squares,
   within 250 to 340 K. What remains is the difference between the two sets
   of model equations. Without bounds the fit is poorly conditioned for the
   larger networks and can return start values of millions of kelvin.
2. Procedure. The open runtime's own state estimation (identify.estimate_state)
   picks the start values, as the legacy pipeline did with JModelica. This is
   what a user of the open runtime would get with the legacy parameters.

legacy_objective() scores the legacy parameters on the open runtime's
identification problem, to tell apart the two reasons why the best objective
of the two runtimes differ.
"""

from datetime import timedelta

import numpy as np
import pandas as pd
from scipy.optimize import lsq_linear

from . import identify, legacy
from .inputs import case900_inputs, input_matrix
from .network import build
from .simulate import free_response, simulate

DAY = timedelta(days=1)
START_RANGE = (250.0, 340.0)    # K, plausible start values of hidden nodes


def best_fit(cfg, theta, data, stored, bounds=START_RANGE):
    """Open-model prediction closest to a stored legacy prediction.

    The zone-air start value is taken from the stored prediction and the
    hidden start values are fitted, within `bounds` (K) unless it is None.
    Returns the prediction at the stored time stamps and the start values.
    """
    A, B = build(cfg, theta)
    U = input_matrix(cfg, data)
    dt = (data.index[1] - data.index[0]).total_seconds()
    on_stored = data.index.isin(stored.index)
    x0 = np.zeros(cfg.n_c)
    x0[0] = stored.iloc[0]
    forced = simulate(A, B, U, x0, dt)[on_stored, 0]
    if cfg.n_c > 1:
        unit = np.eye(cfg.n_c)
        Phi = np.column_stack([free_response(A, unit[j], len(U), dt)[on_stored, 0]
                               for j in range(1, cfg.n_c)])
        target = stored.to_numpy() - forced
        if bounds is None:
            x0[1:] = np.linalg.lstsq(Phi, target, rcond=None)[0]
        else:
            x0[1:] = lsq_linear(Phi, target, bounds=bounds).x
        forced = forced + Phi @ x0[1:]
    return pd.Series(forced, index=data.index[on_stored]), x0


def legacy_objective(name):
    """J of a legacy run's parameters on the open runtime's training problem.

    Both runtimes count the training error at the same weighted points, so
    this J should be close to the stored one. The best J of the two runtimes
    can still differ for two reasons: the problems differ (for example in
    the estimated start values) and the searches differ. Comparing this J with
    the stored legacy J measures the first; comparing the open optimum with
    it measures the second.
    """
    cfg, start_day, _ = legacy.parse_run(name)
    names = cfg.parameter_names()
    (t0, t1), _ = legacy.periods(start_day)
    base, bounds = legacy.bounds(cfg)
    x0 = identify.estimate_state(cfg, base[names], case900_inputs(t0 - DAY, t0))
    problem = identify.Problem(cfg, case900_inputs(t0, t1), x0, bounds)
    return problem.solve(legacy.parameters(name)[names], fixed=True)["J"]


def committed_runs(names=None):
    """Both checks for every committed run and period, one row each.

    Columns: run, period, n_c, fit_diff (largest difference to the stored
    prediction with start values fitted within START_RANGE, K), free_diff
    (the same without bounds), free_min and free_max (hidden start values of
    the fit without bounds, K), replay_diff (largest difference with the open
    state estimation, K), rmse_stored, rmse_fit and rmse_replay (RMSE against
    the reference, K).
    """
    cache = {}

    def inputs(start, end):
        if (start, end) not in cache:
            cache[(start, end)] = case900_inputs(start, end)
        return cache[(start, end)]

    rows = []
    for name in names or legacy.run_names():
        cfg, start_day, _ = legacy.parse_run(name)
        theta = legacy.parameters(name)[cfg.parameter_names()]
        base = legacy.bounds(cfg)[0][cfg.parameter_names()]
        train, test = legacy.periods(start_day)
        # Training starts from states estimated with the base values, as in
        # the legacy pipeline; the test week from the identified values.
        for period, key, (t0, t1), theta_state in [("train", "training", train, base),
                                                   ("valid", "validation", test, theta)]:
            data = inputs(t0, t1)
            stored, reference = legacy.trajectory(name, period)
            fitted, _ = best_fit(cfg, theta, data, stored)
            free, x_free = best_fit(cfg, theta, data, stored, bounds=None)
            x_start = identify.estimate_state(cfg, theta_state, inputs(t0 - DAY, t0))
            replayed, rmse_replay = identify.rmse(cfg, theta, data, x_start)
            at_stored = reference.reindex(stored.index)
            rows.append({
                "run": name,
                "period": period,
                "n_c": cfg.n_c,
                "fit_diff": (fitted - stored).abs().max(),
                "free_diff": (free - stored).abs().max(),
                "free_min": x_free[1:].min() if cfg.n_c > 1 else np.nan,
                "free_max": x_free[1:].max() if cfg.n_c > 1 else np.nan,
                "replay_diff": (replayed.reindex(stored.index) - stored).abs().max(),
                "rmse_stored": legacy.rmse(name, key),
                "rmse_fit": float(np.sqrt(((fitted - at_stored) ** 2).mean())),
                "rmse_replay": rmse_replay,
            })
    return pd.DataFrame(rows)
