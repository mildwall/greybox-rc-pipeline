"""Linear state-space form of the RC networks in models/RC_BESTEST_int.mo.

States are node temperatures in K: the zone air T_z, then the envelope nodes
T_e1..T_eNe, then the interior nodes T_i1..T_iNi. Inputs are

    T_out   outdoor dry-bulb temperature, K
    solar   I_GHI in W/m2 (solar_input "ghi") or simulated solar gain in W ("real")
    Q_rad   radiative internal gains, W
    Q_conv  convective and latent internal gains plus heating minus cooling, W

Topology, as in the Modelica classes:

    T_out -R_e(Ne+1)- C_eNe - ... - C_e2 -R_e2- C_e1 -R_e1- C_z
    C_z -R_iNi- C_iNi - ... - C_i2 -R_i1- C_i1      (interior chain)
    T_out -R_inf- C_z                                (if infiltration)

The envelope chain is numbered from the zone outwards; the interior chain is
numbered from its deepest node towards the zone. Radiative internal gains
enter C_i1, or C_e1 when N_i = 0, or C_z when there is neither. Solar gains
enter C_z, C_e1 or C_i1 depending on the solar node.

R and C parameters are per unit area, as in the paper's Table 3, and are
multiplied by the areas below. beta_sol is in m2 (the legacy parameter
``abs`` times the 12 m2 window area).
"""

import numpy as np

# BESTEST Case 900 areas used in models/RC_BESTEST_int.mo, m2
AREAS = {
    "wall": 48 + 6 * 2.7 + 6 * 2.7 + 8 * 2.7 + 8 * 2.7,   # A_w, 123.6
    "floor": 48.0,                                        # A_z
    "interior": 48.0,                                     # A_i
    "window": 12.0,                                       # A_win
}

INPUTS = ("T_out", "solar", "Q_rad", "Q_conv")


def state_names(cfg):
    return (["T_z"] + [f"T_e{k}" for k in range(1, cfg.n_e + 1)]
            + [f"T_i{k}" for k in range(1, cfg.n_i + 1)])


def build(cfg, theta, areas=AREAS):
    """Return (A, B) of dx/dt = A x + B u for configuration cfg.

    theta maps parameter names (see Config.parameter_names) to values. It may
    be a dict, a pandas Series or a CasADi-friendly mapping; only indexing by
    name and arithmetic are used.
    """
    a_w, a_z, a_i = areas["wall"], areas["floor"], areas["interior"]
    zone, env, inner = 0, list(range(1, cfg.n_e + 1)), list(range(cfg.n_e + 1, cfg.n_c))
    out = -1   # marks the outdoor boundary

    # The legacy classes with no envelope capacitance (C1_E, C2_G, C21_G) size
    # the zone air with the wall area. Kept here so results match the pipeline.
    cap = [theta["C_z"] * (a_w if cfg.n_e == 0 else a_z)]
    cap += [theta[f"C_e{k}"] * a_w for k in range(1, cfg.n_e + 1)]
    cap += [theta[f"C_i{k}"] * a_i for k in range(1, cfg.n_i + 1)]

    # Each edge is (node, node, resistance in K/W).
    chain = [zone] + env + [out]
    edges = [(chain[k], chain[k + 1], theta[f"R_e{k + 1}"] / a_w)
             for k in range(cfg.n_e + 1)]
    if cfg.n_i:
        # zone - C_iNi - ... - C_i1, with R_iNi next to the zone
        deep_to_zone = inner + [zone]
        for k in range(cfg.n_i):
            edges.append((deep_to_zone[k], deep_to_zone[k + 1], theta[f"R_i{k + 1}"] / a_i))
    if cfg.infiltration:
        edges.append((zone, out, theta["R_inf"] / a_z))

    n = cfg.n_c
    A = [[0] * n for _ in range(n)]
    B = [[0] * len(INPUTS) for _ in range(n)]
    for a, b, r in edges:
        for node, other in ((a, b), (b, a)):
            if node == out:
                continue
            A[node][node] = A[node][node] - 1 / (r * cap[node])
            if other == out:
                B[node][0] = B[node][0] + 1 / (r * cap[node])
            else:
                A[node][other] = A[node][other] + 1 / (r * cap[node])

    sol = {"zone": zone, "envelope": env[0] if env else None,
           "interior": inner[0] if inner else None}[cfg.solar_node]
    gain = theta["beta_sol"] if cfg.solar_input == "ghi" else 1.0
    B[sol][1] = gain / cap[sol]

    rad = inner[0] if inner else (env[0] if env else zone)
    B[rad][2] = 1 / cap[rad]
    B[zone][3] = 1 / cap[zone]
    return _as_matrix(A), _as_matrix(B)


def _as_matrix(rows):
    """numpy array for numbers, CasADi matrix for symbols."""
    flat = [x for row in rows for x in row]
    if all(isinstance(x, (int, float, np.floating)) for x in flat):
        return np.array(rows, dtype=float)
    import casadi as ca
    return ca.vertcat(*[ca.horzcat(*row) for row in rows])
