"""Model configurations of Chen, Korolija and Rovas (2026), Eq. (1).

A configuration fixes the number of envelope capacitances N_e, the number of
interior capacitances N_i, where solar gains enter (zone, envelope or interior
node), the solar input (simulated solar gains or global horizontal irradiance)
and whether an infiltration resistance is included.

Each configuration also has the name of the Modelica class that the legacy
pipeline used, for example ``C3_G_glo_sinint_ful_sininf``.
"""

from dataclasses import dataclass
from itertools import product

# Modelica class prefix for each (N_e, N_i). Same table as find_nc() in
# src/pipeline/GB_simulate.py.
CLASS_PREFIX = {
    (0, 0): "C1_E", (1, 0): "C2_E", (2, 0): "C3_E", (3, 0): "C4_E",
    (0, 1): "C2_G", (1, 1): "C3_G", (2, 1): "C4_G", (3, 1): "C5_G",
    (0, 2): "C21_G", (1, 2): "C31_G", (2, 2): "C41_G", (3, 2): "C6_G",
}
SOLAR_NODE_CODE = {"zone": "sinzon", "envelope": "sinext", "interior": "sinint"}
SOLAR_INPUT_CODE = {"real": "actrad", "ghi": "glo"}


@dataclass(frozen=True)
class Config:
    n_e: int
    n_i: int
    solar_node: str = "zone"      # "zone", "envelope" or "interior"
    solar_input: str = "ghi"      # "ghi" or "real"
    infiltration: bool = True

    def __post_init__(self):
        if self.solar_node not in SOLAR_NODE_CODE:
            raise ValueError(f"unknown solar node {self.solar_node!r}")
        if self.solar_input not in SOLAR_INPUT_CODE:
            raise ValueError(f"unknown solar input {self.solar_input!r}")
        if self.solar_node == "envelope" and self.n_e == 0:
            raise ValueError("solar gains cannot enter an envelope node when N_e = 0")
        if self.solar_node == "interior" and self.n_i == 0:
            raise ValueError("solar gains cannot enter an interior node when N_i = 0")

    @property
    def n_c(self):
        """Number of capacitances, N_e + N_i + 1."""
        return self.n_e + self.n_i + 1

    @property
    def n_r(self):
        """Number of resistances."""
        return self.n_e + 1 + self.n_i + int(self.infiltration)

    @property
    def short_name(self):
        """RC label used in the literature, for example 4R3C."""
        return f"{self.n_r}R{self.n_c}C"

    def parameter_names(self):
        """Parameter vector theta of Eq. (3), in the paper's order."""
        names = [f"R_e{k}" for k in range(1, self.n_e + 2)]
        names += [f"C_e{k}" for k in range(1, self.n_e + 1)]
        names += [f"R_i{k}" for k in range(1, self.n_i + 1)]
        names += [f"C_i{k}" for k in range(1, self.n_i + 1)]
        names.append("C_z")
        if self.infiltration:
            names.append("R_inf")
        if self.solar_input == "ghi":
            names.append("beta_sol")
        return names

    def modelica_class(self):
        """Name of the leaf class in models/RC_BESTEST_int.mo."""
        return "_".join([
            CLASS_PREFIX[(self.n_e, self.n_i)],
            SOLAR_INPUT_CODE[self.solar_input],
            SOLAR_NODE_CODE[self.solar_node],
            "ful",
            "sininf" if self.infiltration else "noinf",
        ])

    @classmethod
    def from_modelica_class(cls, name):
        """Inverse of modelica_class(), e.g. 'C3_G_glo_sinint_ful_sininf'."""
        parts = name.split("_")
        prefix = "_".join(parts[:2])
        solar_input, solar_node, _gains, infiltration = parts[2:6]
        n_e, n_i = {v: k for k, v in CLASS_PREFIX.items()}[prefix]
        return cls(
            n_e=n_e,
            n_i=n_i,
            solar_node={v: k for k, v in SOLAR_NODE_CODE.items()}[solar_node],
            solar_input={v: k for k, v in SOLAR_INPUT_CODE.items()}[solar_input],
            infiltration={"sininf": True, "noinf": False}[infiltration],
        )


def all_configs():
    """The 116 feasible configurations: 29 (N_e, N_i, solar node) x 2 x 2."""
    configs = []
    for n_e, n_i, node, solar_input, infiltration in product(
            range(4), range(3), SOLAR_NODE_CODE, SOLAR_INPUT_CODE, (False, True)):
        if (node == "envelope" and n_e == 0) or (node == "interior" and n_i == 0):
            continue
        configs.append(Config(n_e, n_i, node, solar_input, infiltration))
    return configs
