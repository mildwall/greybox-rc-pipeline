"""Exact simulation of a linear RC model with inputs linear between samples."""

import numpy as np
from scipy.linalg import expm


def discretize(A, B, dt):
    """First-order-hold discretization.

    With u linear between samples k and k+1,
    x[k+1] = Ad x[k] + B0 u[k] + B1 (u[k+1] - u[k]).
    """
    n, m = B.shape
    block = np.zeros((n + 2 * m, n + 2 * m))
    block[:n, :n] = A * dt
    block[:n, n:n + m] = B * dt
    block[n:n + m, n + m:] = np.eye(m)
    e = expm(block)
    return e[:n, :n], e[:n, n:n + m], e[:n, n + m:]


def simulate(A, B, U, x0, dt):
    """States at every row of U, starting from x0. U has one input per column."""
    Ad, B0, B1 = discretize(A, B, dt)
    X = np.empty((len(U), len(x0)))
    X[0] = x0
    for k in range(len(U) - 1):
        X[k + 1] = Ad @ X[k] + B0 @ U[k] + B1 @ (U[k + 1] - U[k])
    return X


def free_response(A, x0, steps, dt):
    """States with all inputs at zero, used to fit unknown initial states."""
    Ad = expm(A * dt)
    X = np.empty((steps, len(x0)))
    X[0] = x0
    for k in range(steps - 1):
        X[k + 1] = Ad @ X[k]
    return X
