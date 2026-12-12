# Notation: legacy names and the paper's symbols

The legacy pipeline (`models/RC_BESTEST_int.mo`, `src/pipeline/`,
`data/parameters/`, `results/`) keeps its own parameter and class names. The
notebooks show the notation of the paper (Chen, Korolija and Rovas, 2026).
They translate names for display only, through `notebooks/notation.py`, which
reads `docs/notation_mapping.yaml`. This page is the same mapping in prose.
If the two ever differ, the YAML file is the one the code uses.

## Design of a model

The paper describes each grey-box model by five design choices,
D = (N_e, N_i, α_rad, n_sol, i_inf):

| Symbol | Meaning | Values | Legacy code in the class name |
|---|---|---|---|
| N_e | Envelope capacitances | 0 to 3 | class prefix, see below |
| N_i | Interior capacitances | 0 to 2 | class prefix, see below |
| α_rad | Solar input | Real, GHI | `actrad`, `glo` |
| n_sol | Node that receives the solar gains | n_z (zone), n_e (envelope), n_i (interior) | `sinzon`, `sinext`, `sinint` |
| i_inf | Infiltration resistance | w/o R_inf, w/ R_inf | `noinf`, `sininf` |

A legacy class name such as `C3_G_glo_sinint_ful_sininf` reads: structure
`C3_G`, solar input `glo`, solar node `sinint`, internal gains `ful` (the
same in every run) and infiltration `sininf`.

Solar gains can enter the envelope node only if N_e ≥ 1, and the interior
node only if N_i ≥ 1. Of the 12 × 3 × 2 × 2 = 144 combinations, 116 exist.

## Structures

| Legacy prefix | N_e | N_i | Capacitances N_C | Name without R_inf | Name with R_inf |
|---|---|---|---|---|---|
| `C1_E` | 0 | 0 | 1 | 1R1C | 2R1C |
| `C2_E` | 1 | 0 | 2 | 2R2C | 3R2C |
| `C3_E` | 2 | 0 | 3 | 3R3C | 4R3C |
| `C4_E` | 3 | 0 | 4 | 4R4C | 5R4C |
| `C2_G` | 0 | 1 | 2 | 2R2C | 3R2C |
| `C3_G` | 1 | 1 | 3 | 3R3C | 4R3C |
| `C4_G` | 2 | 1 | 4 | 4R4C | 5R4C |
| `C5_G` | 3 | 1 | 5 | 5R5C | 6R5C |
| `C21_G` | 0 | 2 | 3 | 3R3C | 4R3C |
| `C31_G` | 1 | 2 | 4 | 4R4C | 5R4C |
| `C41_G` | 2 | 2 | 5 | 5R5C | 6R5C |
| `C6_G` | 3 | 2 | 6 | 6R6C | 7R6C |

N_C = N_e + N_i + 1. The number of resistances is N_e + 1 on the envelope
side, N_i on the interior side, plus R_inf when it is present. Notebook 01
builds these names from the design choices and checks the parameter list
of every class against the Modelica file.

## Network

From the `connect()` statements in `models/RC_BESTEST_int.mo`:

```
T_out --R_e(Ne+1)-- [C_eNe] -- ... --R_e2-- [C_e1] --R_e1-- [C_z]    envelope
[C_z] --R_iNi-- [C_iNi] -- ... --R_i1-- [C_i1]                       interior
T_out --R_inf-- [C_z]                                                 if w/ R_inf
```

The envelope chain is numbered from the zone outwards. The interior chain
is numbered from its deepest node towards the zone. Convective gains and the
heating or cooling power enter C_z. Radiative internal gains enter C_i1 if
there is one, otherwise C_e1, otherwise C_z. Solar gains enter the node
given by n_sol.

## Parameters

Resistances and capacitances are per square metre of the surface they
belong to. The Modelica classes multiply them by the areas of BESTEST
Case 900: wall 123.6 m², floor 48 m², interior surfaces 48 m², windows
12 m².

| Legacy | Paper | Unit | Area | Description |
|---|---|---|---|---|
| `r_w1` | R_e1 | m²K/W | wall | Envelope resistance next to the zone node |
| `r_w2` | R_e2 | m²K/W | wall | Envelope resistance, second from the zone |
| `r_w3` | R_e3 | m²K/W | wall | Envelope resistance, third from the zone |
| `r_w4` | R_e4 | m²K/W | wall | Envelope resistance, fourth from the zone (N_e = 3 only) |
| `c_w1` | C_e1 | J/(m²K) | wall | Envelope capacitance next to the zone |
| `c_w2` | C_e2 | J/(m²K) | wall | Envelope capacitance, second from the zone |
| `c_w3` | C_e3 | J/(m²K) | wall | Envelope capacitance, third from the zone |
| `r_iw1` | R_i1 | m²K/W | interior | Interior resistance next to the deepest interior node |
| `r_iw2` | R_i2 | m²K/W | interior | Interior resistance next to the zone (N_i = 2 only) |
| `c_iw1` | C_i1 | J/(m²K) | interior | Deepest interior capacitance |
| `c_iw2` | C_i2 | J/(m²K) | interior | Interior capacitance next to the zone (N_i = 2 only) |
| `c_z` | C_z | J/(m²K) | floor | Zone capacitance |
| `r_inf` | R_inf | m²K/W | floor | Infiltration resistance between outdoor air and the zone |
| `abs` | β_sol | m² | window | Solar coefficient, β_sol = `abs` × 12 m² (GHI input only) |

Two details of the legacy classes:

- When N_e = 0 (`C1_E`, `C2_G`, `C21_G`), C_z is multiplied by the wall
  area, not the floor area.
- `abs` is a dimensionless coefficient, bounded 0 to 2 in
  `data/parameters/`. The classes multiply it by the window area,
  `A_win` = 12 m². The paper reports the product, β_sol, as an effective
  area in m² (0 to 24 m²).

The Modelica file also defines `r_w5`, `c_w4`, `c_w5`, `r_iw3`, `c_iw3`,
`c_f1`, `r_f1` and `r_f2`. They belong to other classes in the file and are
not used by the 116 configurations.

## Use in a notebook

```python
import notation

notation.paper_of("c_iw1")                       # 'C_i1'
notation.STRUCTURES["C31_G"]                     # (1, 2)
notation.design("C3_G_glo_sinint_ful_sininf")    # N_e, N_i, alpha_rad, n_sol, i_inf
```

`notation.decode_config` turns the integer codes of a file in
`configs/params/` into the class-name codes above, using the same tables as
`src/pipeline/GB_simulate.py`.
