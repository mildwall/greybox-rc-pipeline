"""Parameter identification with CasADi, IPOPT and MUMPS.

The method follows the legacy pipeline (src/pipeline/GB_simulate.py):

1. State estimation over the day before a window: the node temperatures at
   the start of that day are fitted to the reference zone-air temperature,
   within bounds, with the parameters held fixed. The states at the end of the
   day are then shifted so that the zone-air state equals the reference.
2. Parameter estimation over the training window by direct collocation, as
   JModelica did it for MPCPy: one element per sample interval (1 h),
   3 Radau points per element and inputs taken at the collocation points.
   The objective J is the integral of the squared zone-air error over the
   window, in K2 s, computed as JModelica did it: the error is counted at the
   Radau points of every hour (9.3, 38.7 and 60 minutes) with the Radau
   weights (0.376, 0.512 and 0.111), against the reference interpolated
   between its 10-minute values. Step 1 counts the error in the same way.
   Initial states are fixed from step 1, computed with the base parameter
   values.
3. Multi-start: a centred Latin Hypercube sample within the bounds plus the
   base values. The best start is the lowest objective among the solves that
   IPOPT reports as successful.

A failed state estimation, or a search in which no start converged, raises a
RuntimeError. The legacy pipeline went on in both cases.

Differences from the legacy runs: IPOPT 3.14 with MUMPS instead of IPOPT 3.12
with HSL MA57, CasADi instead of JModelica's own collocation, the state
estimation solved as a linear least-squares problem (the model is linear),
and IPOPT's relative tolerance set to 1e-6, the value stated in the paper.
"""

import time

import casadi as ca
import numpy as np
import pandas as pd
from scipy.optimize import lsq_linear
from scipy.stats import qmc

from .inputs import input_matrix
from .network import build
from .simulate import discretize, simulate

# State bounds used by insert_state() in the legacy pipeline, K
STATE_BOUNDS = {"T_z": (283.15, 308.15), "T_e": (263.15, 318.15), "T_i": (273.15, 308.15)}

# max_iter and max_cpu_time as in GB_simulate.py; tol is the relative
# tolerance stated in the paper (GB_simulate.py does not set it).
IPOPT_OPTIONS = {"max_iter": 1000, "max_cpu_time": 600, "tol": 1e-6,
                 "linear_solver": "mumps", "print_level": 0, "sb": "yes"}


def _state_bounds(cfg):
    names = ["T_z"] + ["T_e"] * cfg.n_e + ["T_i"] * cfg.n_i
    lo, hi = zip(*(STATE_BOUNDS[n] for n in names))
    return np.array(lo), np.array(hi)


def estimate_state(cfg, theta, prior, sample="1h", degree=3):
    """States at the end of the data frame `prior`, as in the legacy pipeline.

    `prior` is one day of inputs on a regular grid (see inputs.case900_inputs)
    with the reference zone-air temperature in column T_z. Raises RuntimeError
    if the least-squares fit fails.
    """
    A, B = build(cfg, theta)
    U = input_matrix(cfg, prior)
    dt = (prior.index[1] - prior.index[0]).total_seconds()
    n = cfg.n_c
    forced = simulate(A, B, U, np.zeros(n), dt)
    Ad = discretize(A, B, dt)[0]
    # zone-air response to each initial state, at every grid point
    response = np.empty((len(U), n, n))
    response[0] = np.eye(n)
    for k in range(1, len(U)):
        response[k] = Ad @ response[k - 1]

    # The error is counted at the Radau points of every hour, as in Problem.
    # Each is reached by one step from the last grid point at or before it.
    t_data = (prior.index - prior.index[0]).total_seconds().to_numpy()
    t_elem = t_data[sample_times(prior.index, sample)]
    tau, _, weights = radau(degree)
    Phi, y = [], []
    for tau_j, w_j in zip(tau[1:], weights):
        t_j = t_elem[:-1] + (t_elem[1] - t_elem[0]) * tau_j
        k = np.searchsorted(t_data, t_j, side="right") - 1
        Aj, B0, B1 = discretize(A, B, t_j[0] - t_data[k[0]])
        U_j = np.column_stack([np.interp(t_j, t_data, u) for u in U.T])
        forced_j = forced[k] @ Aj.T + U[k] @ B0.T + (U_j - U[k]) @ B1.T
        target = np.interp(t_j, t_data, prior["T_z"].to_numpy())
        Phi.append(np.sqrt(w_j) * (Aj @ response[k])[:, 0, :])
        y.append(np.sqrt(w_j) * (target - forced_j[:, 0]))
    fit = lsq_linear(np.concatenate(Phi), np.concatenate(y), bounds=_state_bounds(cfg))
    if not (fit.success and np.isfinite(fit.x).all()):
        raise RuntimeError(f"state estimation of {cfg.modelica_class()} failed for the day "
                           f"from {prior.index[0]}: {fit.message}")
    x_end = response[-1] @ fit.x + forced[-1]
    return x_end - (x_end[0] - prior["T_z"].iloc[-1])


def sample_times(index, sample):
    """Boolean mask of grid points that fall on the hourly sample."""
    step = pd.Timedelta(sample)
    return ((index - index[0]) % step) == pd.Timedelta(0)


def radau(degree):
    """Radau points tau (with 0 prepended), derivative matrix D and weights.

    D[r, j] is the derivative of Lagrange basis polynomial r at point j. The
    weights belong to tau[1:]; with them the weighted sum of a polynomial of
    degree 2 * degree - 2 or lower is its exact integral from 0 to 1.
    """
    tau = [0.0] + ca.collocation_points(degree, "radau")
    D = np.zeros((degree + 1, degree + 1))
    for r in range(degree + 1):
        p = np.poly1d([1.0])
        for s in range(degree + 1):
            if s != r:
                p *= np.poly1d([1.0, -tau[s]]) / (tau[r] - tau[s])
        D[r] = [np.polyder(p)(t) for t in tau]
    powers = np.vander(tau[1:], increasing=True).T
    weights = np.linalg.solve(powers, 1 / np.arange(1, degree + 1))
    return np.array(tau), D, weights


class Problem:
    """Direct-collocation estimation problem for one configuration and window.

    Build once, then call solve() from many starting points.
    """

    def __init__(self, cfg, data, x0, bounds, sample="1h", degree=3):
        self.cfg, self.names = cfg, cfg.parameter_names()
        self.lo = np.array([bounds[p][0] for p in self.names])
        self.hi = np.array([bounds[p][1] for p in self.names])
        n, d = cfg.n_c, degree

        on_sample = sample_times(data.index, sample)
        t_data = (data.index - data.index[0]).total_seconds().to_numpy()
        t_elem = t_data[on_sample]                          # element boundaries
        h = t_elem[1] - t_elem[0]
        N = len(t_elem) - 1
        tau, D, weights = radau(d)

        # inputs at every collocation point, by linear interpolation
        U = input_matrix(cfg, data)
        t_col = (t_elem[:-1, None] + h * tau[None, 1:]).ravel()          # N*d times
        U_col = np.column_stack([np.interp(t_col, t_data, U[:, i]) for i in range(U.shape[1])])

        z = ca.MX.sym("z", len(self.names))                 # parameters scaled to [0, 1]
        theta = {p: self.lo[i] + z[i] * (self.hi[i] - self.lo[i]) for i, p in enumerate(self.names)}
        A, B = build(cfg, theta)
        X = ca.MX.sym("X", n, N * d + 1)                    # column 0 is the initial state

        g = [X[:, 0] - x0]
        for j in range(1, d + 1):
            slope = D[0, j] * X[:, 0:N * d:d]
            for r in range(1, d + 1):
                slope = slope + D[r, j] * X[:, r:N * d + 1:d]
            u_j = U_col[j - 1::d]                           # (N, inputs)
            g.append(ca.vec(slope - h * (ca.mtimes(A, X[:, j:N * d + 1:d]) + ca.mtimes(B, u_j.T))))

        # Integral of the squared error: the weighted sum over the Radau points
        # of every element, times the element length.
        y = np.interp(t_col, t_data, data["T_z"].to_numpy())
        err = X[0, 1:] - y.reshape(1, -1)
        J = h * ca.dot(np.tile(weights, N).reshape(1, -1), err ** 2)
        nlp = {"x": ca.veccat(z, X), "f": J, "g": ca.vertcat(*g)}
        self.solver = ca.nlpsol("rc", "ipopt", nlp, {"ipopt": IPOPT_OPTIONS, "print_time": False})
        self.n_z = len(self.names)
        self.x0, self.d = np.asarray(x0, float), d
        self.U, self.t_data, self.t_col = U, t_data, t_col

    def solve(self, theta_start, fixed=False):
        """Solve from a starting parameter set; returns a result dict.

        With fixed=True the parameters are held at theta_start, which gives the
        objective of a known parameter set on this discretization.
        """
        z0 = (np.array([theta_start[p] for p in self.names]) - self.lo) / (self.hi - self.lo)
        A, B = build(self.cfg, dict(theta_start))
        dt = self.t_data[1] - self.t_data[0]
        X0 = simulate(A, B, self.U, self.x0, dt)
        Xguess = np.column_stack([np.interp(self.t_col, self.t_data, X0[:, i]) for i in range(X0.shape[1])])
        x_init = np.concatenate([z0, self.x0, Xguess.ravel()])
        free = np.full(x_init.size - self.n_z, np.inf)
        lbx = np.concatenate([z0 if fixed else np.zeros(self.n_z), -free])
        ubx = np.concatenate([z0 if fixed else np.ones(self.n_z), free])
        t = time.perf_counter()
        sol = self.solver(x0=x_init, lbx=lbx, ubx=ubx, lbg=0, ubg=0)
        stats = self.solver.stats()
        z = np.clip(np.array(sol["x"][:self.n_z]).ravel(), 0, 1)
        return {
            "theta": pd.Series(self.lo + z * (self.hi - self.lo), index=self.names),
            "J": float(sol["f"]),
            "status": stats["return_status"],
            "success": bool(stats["success"]),
            "iterations": stats["iter_count"],
            "seconds": time.perf_counter() - t,
        }


def lhs_starts(names, bounds, n, seed=0):
    """Centred Latin Hypercube sample of n parameter sets within the bounds."""
    unit = qmc.LatinHypercube(d=len(names), scramble=False, seed=seed).random(n)
    lo = np.array([bounds[p][0] for p in names])
    hi = np.array([bounds[p][1] for p in names])
    return [pd.Series(lo + u * (hi - lo), index=names) for u in unit]


def identify(cfg, train, prior, bounds, base, n_starts=20, seed=0, sample="1h"):
    """Multi-start identification. Returns (best result, list of all results).

    Raises RuntimeError if the state estimation fails or no start converged.
    """
    names = cfg.parameter_names()
    base = pd.Series({p: base[p] for p in names})
    x0 = estimate_state(cfg, base, prior, sample)
    problem = Problem(cfg, train, x0, bounds, sample)
    starts = lhs_starts(names, bounds, n_starts, seed) + [base]
    results = [problem.solve(s) for s in starts]
    solved = [r for r in results if r["success"]]
    if not solved:
        messages = ", ".join(sorted({r["status"] for r in results}))
        raise RuntimeError(f"none of the {len(results)} starts of {cfg.modelica_class()} converged for "
                           f"the training period from {train.index[0]}: {messages}")
    best = min(solved, key=lambda r: r["J"])
    return best, results


def rmse(cfg, theta, data, x0, sample="1h"):
    """Simulated zone-air temperature and its RMSE against the reference, K."""
    A, B = build(cfg, theta)
    dt = (data.index[1] - data.index[0]).total_seconds()
    T_z = simulate(A, B, input_matrix(cfg, data), x0, dt)[:, 0]
    mask = sample_times(data.index, sample)
    err = T_z[mask] - data["T_z"].to_numpy()[mask]
    return pd.Series(T_z, index=data.index), float(np.sqrt(np.mean(err ** 2)))
