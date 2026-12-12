"""Translate legacy pipeline names into the paper's notation, for display.

Loads docs/notation_mapping.yaml once and exposes:

- PARAMETERS: legacy parameter name -> dict(paper, unit, area, desc, ...)
- LEGACY_TO_PAPER: legacy parameter name -> paper name, e.g. r_iw1 -> R_i1
- STRUCTURES: legacy class prefix -> (N_e, N_i), e.g. C31_G -> (1, 2)
- ALPHA_RAD, N_SOL, I_INF: legacy codes of the other design choices

and integer decoders for the configuration files in configs/, mirroring
src/pipeline/GB_simulate.py (COMPLEXITY_BY_INDEX and the others below).
"""

from pathlib import Path

import yaml

_MAPPING = Path(__file__).resolve().parent.parent / "docs" / "notation_mapping.yaml"

with _MAPPING.open(encoding="utf-8") as f:
    _RAW = yaml.safe_load(f)

PARAMETERS = _RAW["parameters"]
LEGACY_TO_PAPER = {k: v["paper"] for k, v in PARAMETERS.items()}
AREAS = _RAW["areas"]
STRUCTURES = {k: (v["N_e"], v["N_i"]) for k, v in _RAW["structures"].items()}
ALPHA_RAD = _RAW["alpha_rad"]
N_SOL = _RAW["n_sol"]
I_INF = _RAW["i_inf"]

# Integer codes used in configs/params/*.json, as in GB_simulate.py.
COMPLEXITY_BY_INDEX = {
    0: "C8_D", 4: "C6_G", 5: "C3_G", 6: "C2_G", 7: "C5_G", 8: "C4_G",
    9: "C31_G", 10: "C1_E", 11: "C2_E", 12: "C3_E", 13: "C4_E",
    14: "C41_G", 15: "C21_G",
}
RADIATIVE_INPUT = {0: "adj", 1: "glo", 2: "glodir", 3: "glodif", 4: "dirdif",
                   5: "glohor", 6: "radwin", 7: "actrad"}
SOLAR_NODE = {0: "sinzon", 1: "sinint", 2: "sinflo", 3: "duazon", 4: "duaint",
              5: "duaflo", 6: "sinext"}
INFILTRATION = {0: "sininf", 1: "noinf", 2: "duainf"}
INTERNAL_GAIN = {0: "ful", 1: "sen"}

_DECODERS = {
    "model_complexities": COMPLEXITY_BY_INDEX,
    "radiative_inputs": RADIATIVE_INPUT,
    "solar_nodes": SOLAR_NODE,
    "infiltrations": INFILTRATION,
    "internal_gains": INTERNAL_GAIN,
}


def paper_of(name, default=None):
    """Paper name of one legacy parameter, e.g. c_w1 -> C_e1."""
    return LEGACY_TO_PAPER.get(name, default)


def design(modelica_class):
    """Design choices of a legacy class, e.g. C3_G_glo_sinint_ful_sininf.

    Returns a dict with N_e, N_i, alpha_rad, n_sol and i_inf.
    """
    parts = modelica_class.split("_")
    n_e, n_i = STRUCTURES["_".join(parts[:2])]
    return {"N_e": n_e, "N_i": n_i, "alpha_rad": ALPHA_RAD[parts[2]],
            "n_sol": N_SOL[parts[3]], "i_inf": I_INF[parts[5]]}


def decode_config(cfg):
    """Replace the integer codes of a configs/params/*.json dict by names.

    Unknown codes show as '<i?>' so that bad data stays visible.
    """
    decoded = dict(cfg)
    for key, codes in _DECODERS.items():
        if key in decoded:
            decoded[key] = [codes.get(i, f"<{i}?>") for i in decoded[key]]
    return decoded
