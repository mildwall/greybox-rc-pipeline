"""Tests of how the open runtime counts the training error.

From the repository root:

    python -m unittest discover tests

The points and weights are written out here instead of being taken from
greybox.identify, so that a change there makes a test fail.
"""

import sys
import unittest
from datetime import timedelta
from pathlib import Path
from unittest import mock

import numpy as np
from scipy.optimize import lsq_linear

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))

from greybox import Config, legacy, simulate                      # noqa: E402
from greybox import identify as idf                               # noqa: E402
from greybox.inputs import case900_inputs, input_matrix           # noqa: E402
from greybox.network import build                                 # noqa: E402

# Radau IIA points and weights of order 5, as fractions of an hour
POINTS = np.array([(4 - 6 ** 0.5) / 10, (4 + 6 ** 0.5) / 10, 1.0])
WEIGHTS = np.array([(16 - 6 ** 0.5) / 36, (16 + 6 ** 0.5) / 36, 1 / 9])

DAY = timedelta(days=1)
CFG = Config.from_modelica_class("C3_G_glo_sinint_ful_sininf")    # the 4R3C model of notebook 03
NAMES = CFG.parameter_names()
BASE, BOUNDS = legacy.bounds(CFG)


def legacy_j(name):
    """Lowest positive J stored by a legacy run."""
    J = legacy.starts(name)["J"]
    return J[J > 0].min()


class TrainingError(unittest.TestCase):

    def test_points_and_weights(self):
        tau, _, weights = idf.radau(3)
        np.testing.assert_allclose(tau[1:] * 60, [9.3031, 38.6969, 60], atol=1e-4)
        np.testing.assert_allclose(weights, [0.376403, 0.512486, 0.111111], atol=1e-6)
        np.testing.assert_allclose(tau[1:], POINTS, atol=1e-12)
        np.testing.assert_allclose(weights, WEIGHTS, atol=1e-12)

    def test_objective_gives_back_the_stored_legacy_values(self):
        """J of the legacy parameters against the J that JModelica stored.

        Runs of three structures and both weeks. Counting the error at the
        full hours only is 0.8% to 15% away from these values.
        """
        for config in ("C2_E_glo_sinext_ful_sininf", "C3_G_glo_sinint_ful_sininf",
                       "C4_G_glo_sinext_ful_sininf"):
            for day in (42, 244):
                name = f"Case900_{config}_{day}_DRYCOLD_7"
                with self.subTest(run=name):
                    cfg, _, _ = legacy.parse_run(name)
                    names = cfg.parameter_names()
                    (t0, t1), _ = legacy.periods(day)
                    base, bounds = legacy.bounds(cfg)
                    x0 = idf.estimate_state(cfg, base[names], case900_inputs(t0 - DAY, t0))
                    problem = idf.Problem(cfg, case900_inputs(t0, t1), x0, bounds)
                    J = problem.solve(legacy.parameters(name)[names], fixed=True)["J"]
                    self.assertAlmostEqual(J / legacy_j(name), 1, delta=1e-3)

    def test_state_estimation_uses_the_same_points_and_weights(self):
        """Against a fit that reads the three points off a one-minute simulation."""
        (t0, _), _ = legacy.periods(42)
        prior, fine = case900_inputs(t0 - DAY, t0), case900_inputs(t0 - DAY, t0, step="1min")
        A, B = build(CFG, BASE)
        U, seconds = input_matrix(CFG, fine), np.arange(len(fine)) * 60.0
        at = (np.arange(24)[:, None] + POINTS).ravel() * 3600

        def run(x0, inputs):
            X = simulate(A, B, inputs, x0, 60.0)
            return np.interp(at, seconds, X[:, 0]), X[-1]

        forced, forced_end = run(np.zeros(3), U)
        response, response_end = zip(*(run(e, 0 * U) for e in np.eye(3)))
        root_w = np.sqrt(np.tile(WEIGHTS, 24))
        target = np.interp(at, seconds, fine["T_z"])
        lower, upper = idf._state_bounds(CFG)
        x0 = lsq_linear(np.column_stack(response) * root_w[:, None], (target - forced) * root_w,
                        bounds=(lower, upper)).x
        end = np.column_stack(response_end) @ x0 + forced_end
        expected = end - (end[0] - fine["T_z"].iloc[-1])
        np.testing.assert_allclose(idf.estimate_state(CFG, BASE[NAMES], prior), expected, atol=1e-3)


class Identification(unittest.TestCase):

    def setUp(self):
        (t0, t1), _ = legacy.periods(42)
        self.prior, self.train = case900_inputs(t0 - DAY, t0), case900_inputs(t0, t1)

    def test_best_start_reaches_the_stored_legacy_optimum(self):
        best, results = idf.identify(CFG, self.train, self.prior, BOUNDS, BASE, n_starts=2)
        self.assertEqual(len(results), 3)
        self.assertEqual(best["J"], min(r["J"] for r in results if r["success"]))
        self.assertAlmostEqual(best["J"] / legacy_j(f"Case900_{CFG.modelica_class()}_42_DRYCOLD_7"), 1, delta=1e-3)

    def test_failed_state_estimation_stops(self):
        def failing(*args, **kwargs):
            fit = lsq_linear(*args, **kwargs)
            fit.success = False
            return fit

        with mock.patch.object(idf, "lsq_linear", failing):
            with self.assertRaisesRegex(RuntimeError, "state estimation of C3_G"):
                idf.identify(CFG, self.train, self.prior, BOUNDS, BASE, n_starts=1)

    def test_no_converged_start_stops(self):
        with mock.patch.dict(idf.IPOPT_OPTIONS, {"max_iter": 1}):
            with self.assertRaisesRegex(RuntimeError, "none of the 3 starts.*Maximum_Iterations_Exceeded"):
                idf.identify(CFG, self.train, self.prior, BOUNDS, BASE, n_starts=2)


if __name__ == "__main__":
    unittest.main()
