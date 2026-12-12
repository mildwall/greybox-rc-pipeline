# greybox-rc-pipeline

Tools to test many grey-box RC model structures on one building's data.

A grey-box model predicts the zone-air temperature of a building with a
small network of thermal resistances (R) and capacitances (C). The network
comes from physics; the values of R and C are identified from data. There
are many ways to draw the network, and this repository asks:

> Which design choices of a single-zone RC model matter for its prediction
> accuracy, and what do they cost to identify?

It builds 116 model configurations from five design choices, identifies the
parameters of each on a training week, and compares them on the following
test week and on solver effort. The method is described in:

Chen, G., Korolija, I., & Rovas, D. (2026). Evaluating single-zone grey-box
thermal models: Impact of model structure on prediction accuracy and
computational cost. *Energy and Buildings*, 357, 117139.
https://doi.org/10.1016/j.enbuild.2026.117139

The paper's experiment solved 33,408 identification problems: the 116
configurations, each on 48 training weeks, in six building and climate
scenarios (four BESTEST cases in Denver, and Case 900 also in London and
Barcelona). Its data are public at
[doi:10.5522/04/30082495](https://doi.org/10.5522/04/30082495). Notebook 05
recomputes the paper's results from copies of the deposit files it needs
and from one derived file of per-run test-week sums and solver times. That
file is not part of the deposit: it was built for this repository from the
paper's processed tables, which are not public. The R² of Tables 4 and 5
and the solver times of Table 5 and Fig. 13 need it. Figs. 7 and 9 also use the Denver
weather file and the solar input in `data/`. The repository also holds 232
earlier runs of BESTEST Case 900, which serve as a demonstrator of the
pipeline (notebook 04).

## Main results of the paper

The numbers below are output of notebook 05, which recomputes them from
the paper's per-run data. BESTEST cases are standard single-zone test
buildings; the reference data come from simulations, not from
measurements.

The first table gives the median RMSE of the zone-air temperature over the
test week, in K, of the paper's runs that share each value of a design
choice, pooled over all six scenarios. The paper does not print these
medians.

| Design choice | Median test-week RMSE (K) |
|---|---|
| Envelope capacitances N_e | 0: 1.98, 1: 1.23, 2: 1.21, 3: 1.29 |
| Interior capacitances N_i | 0: 1.48, 1: 1.31, 2: 1.33 |
| Node receiving the solar gains n_sol | zone: 1.64, envelope: 1.03, interior: 1.17 |
| Infiltration resistance i_inf | without R_inf: 1.36, with R_inf: 1.37 |
| Solar input α_rad | simulated solar gains (Real): 1.20, global horizontal irradiance (GHI): 1.53 |

Within each design choice, the median is highest without an envelope
capacitance, with the solar gains on the zone node and with solar gains
estimated from GHI. The infiltration resistance lowers the median in five
scenarios and raises it in Case 980, so pooled over all six it changes the
median little. Fig. 8 of the paper shows the same choices for each
scenario.

The second table is Table 5 of the paper, recomputed; every value agrees
with the paper at its printed precision. It compares four ways of choosing
a model with the baseline of all 116 configurations. Each value is the
median [minimum, maximum] over the six scenarios. The solver time is that
of all starts of one identification. In row 4 it is the sum over all
plausible models of a week, since all of them must be identified to find
the best one.

| Approach | RMSE (K) | R² | Solver time (min) |
|---|---|---|---|
| Baseline: all configurations | 1.53 [0.47, 4.65] | 0.74 [-3.53, 0.99] | 7.1 [0.4, 136.3] |
| 1. Plausible model | 0.77 [0.47, 1.57] | 0.93 [-0.13, 0.99] | 8.3 [1.1, 73.8] |
| 2. Proper complexity | 0.76 [0.47, 1.17] | 0.94 [0.29, 0.99] | 6.2 [1.6, 73.8] |
| 3. Recommended structure | 0.66 [0.47, 1.00] | 0.95 [0.79, 0.99] | 4.7 [1.6, 28.4] |
| 4. Optimal structure | 0.41 [0.37, 0.68] | 0.98 [0.93, 0.99] | 149.9 [73.6, 435.1] |

1. A plausible model has at least one envelope capacitance, its solar gains
   on the envelope or interior node, the simulated solar gains as input, and
   an infiltration resistance (except in Case 980).
2. Proper complexity keeps the plausible models with three or four
   capacitances.
3. The recommended structures are the three best of those in Case 900:
   (N_e, N_i, n_sol) = (2, 1, envelope), (2, 0, envelope) and
   (1, 1, interior).
4. The optimal structure is the plausible model with the lowest test-week
   RMSE in each week. Finding it means identifying every plausible model,
   hence the solver time.

![Test-week RMSE against solver time, by approach and scenario](docs/figures/paper_fig13_accuracy_time.png)

The figure is Fig. 13 of the paper, recomputed by notebook 05, with one
panel per scenario. Each point is a mean test-week RMSE and a mean solver
time: of all configurations (baseline), of each of the eight 3C-4C
structures among the plausible models (diamonds for the three recommended
ones), and of the optimal structure, whose time is that of all plausible
models of a week. As in the paper, the plausible-model step has no point.
In Table 5, choosing the structure anew in each week gives the lowest RMSE,
at about 32 times the median solver time of the recommended structures
(149.9 / 4.7 min); the paper says "approximately thirty-fold".

To reproduce the tables and the figure, run notebook 05. It reads only
files in this repository and runs in under a minute:

```
jupyter nbconvert --to notebook --execute --inplace notebooks/05_paper_results.ipynb
```

Notebook 05 prints each value of Tables 4 and 5, and each number the
paper's text quotes, beside the paper's value. For Figs. 7 to 13 it
compares every recomputed value with the deposit's figure file and prints
how many differ and by how much at most. The notebook ends with a list of
every difference.

## Notebooks

The notebooks are committed with their outputs, so they can be read on
GitHub without running anything. They read only files in this repository.

| Notebook | Content |
|---|---|
| [01_rc_model_definition](notebooks/01_rc_model_definition.ipynb) | The five design choices, the 116 configurations, the RC networks and their parameters, checked against the Modelica classes |
| [02_data_generation](notebooks/02_data_generation.ipynb) | The reference data: BESTEST Case 900 simulated in BOPTEST (a building simulation framework for testing controllers), the weather file, the two periods and the run grid |
| [03_model_identification](notebooks/03_model_identification.ipynb) | How the parameters are identified, step by step, for one run with the legacy and the open runtime |
| [04_results_analysis](notebooks/04_results_analysis.ipynb) | A demonstrator of the pipeline: accuracy and cost of the 232 committed runs, and checks of the open runtime against them |
| [05_paper_results](notebooks/05_paper_results.ipynb) | The paper's results: Tables 4 and 5 and Figs. 7 to 13, recomputed from copies of the public data deposit and a derived file that is not part of it, and compared with the paper |

The reference data are simulation output, not measurements from a real
building. No part of this repository is validated on measured data.

## What you can run without JModelica

The 232 committed runs were made with a Python 2.7 pipeline that needs
JModelica.org, a Modelica simulation and optimization tool that is no longer
maintained (see "Legacy pipeline" below).
Everything in this section needs only Python 3.11 and packages from PyPI.

```
conda env create -f environment/environment.yml
conda activate greybox-pipeline
```

or, without conda, `python -m pip install -r environment/requirements.txt`.

- **The notebooks.** `jupyter lab notebooks/`.
- **The open runtime, `src/greybox/`.** This is a plain Python 3 version of
  the RC models and of the parameter identification. It uses CasADi with
  IPOPT and the open-source linear solver MUMPS. Notebook 04 shows that it
  reproduces the committed predictions. Each run stores two predictions, one
  for the training week and one for the test week. With the committed
  parameters and fitted initial node temperatures, 456 of these 464
  predictions are matched within 0.02 K. Identifying 28 of the runs again
  with the open runtime gives a training-week RMSE within 0.05 K of the
  legacy result in every one of them.
- **Identifying a subset again.** From the repository root:

  ```
  python scripts/identify_case900.py --test --workers 4
  ```

  This repeats 28 of the 232 identifications with the open runtime: one
  configuration for each of the 12 RC structures, plus the 4R3C and 7R6C
  models (the names count resistances and capacitances) with solar gains
  on the interior node, each on both weeks. The
  results go to `results/case900_open/`, which holds the committed output
  of this command. With 12 workers on a 16-thread desktop the 28 runs took
  20 minutes. Most single runs take under a minute; the slowest took about
  20 minutes. Without `--test` the script repeats all 232 runs, which takes
  hours.

A minimal use of the open runtime:

```python
import sys
sys.path.insert(0, "src")

from datetime import timedelta
from greybox import Config, legacy
from greybox import identify as idf
from greybox.inputs import case900_inputs

cfg = Config.from_modelica_class("C3_G_glo_sinint_ful_sininf")   # a 4R3C model
(t0, t1), _ = legacy.periods(42)                                 # training week
base, bounds = legacy.bounds(cfg)
prior = case900_inputs(t0 - timedelta(days=1), t0)              # day before, for state estimation
best, starts = idf.identify(cfg, case900_inputs(t0, t1), prior, bounds, base)
print(best["J"], best["theta"])
```

## Legacy pipeline

The committed runs in `results/case900_peak/` were produced by the code in
`src/pipeline/`, `src/mopy/` and `models/`, kept here as it ran. It uses a
modified MPCPy 0.1.0 with JModelica.org (r14023) and IPOPT 3.12.4 with the
HSL solver MA57, in Python 2.7. It ran in an Apptainer container on UCL's
Myriad cluster, one array task per configuration file in `configs/`.
`environment/apptainer_setup.md` records how the container was built, and
`scripts/submit_job_standard.sh` and `scripts/bash.sh` are the job scripts.
Notebook 03 explains the three stages of each run and how the open runtime
differs.

## Repository layout

| Folder | Content |
|---|---|
| `configs/` | Run lists and per-task configuration files of the legacy pipeline |
| `data/` | Reference data, weather file, parameter bounds and base values |
| `docs/` | Notation of the paper against the legacy names; figures for this page |
| `environment/` | Python 3 environment files; notes on the legacy container |
| `models/` | Modelica library of the RC models (`RC_BESTEST_int.mo`) |
| `notebooks/` | Notebooks 01 to 05 and their helpers (`notation.py`, `analysis.py`, `paper.py`) |
| `results/paper_ucl_rdr/` | Copies of the files of the paper's data deposit that notebook 05 reads, with `MANIFEST.md` and MD5 checksums |
| `results/paper_derived/` | Per-run solver time and test-week sums of the paper's runs, for the R² and solver times of notebook 05; derived for this repository, not part of the deposit; with `MANIFEST.md` |
| `results/case900_peak/` | Raw output of the 232 legacy runs, with `MANIFEST.md` |
| `results/case900_data_peak/` | The same runs gathered into tables, with the scripts that built them |
| `results/case900_open/` | Subset of 28 runs made with the open runtime (`scripts/identify_case900.py --test`) |
| `scripts/` | Legacy HPC job scripts; `identify_case900.py` for the open runtime; `paper_test_week_sums.py`, which built `results/paper_derived/` |
| `src/pipeline/`, `src/mopy/` | Legacy identification pipeline (Python 2.7 and 3) |
| `src/greybox/` | Open Python 3 runtime |

`docs/notation_mapping.md` maps the legacy names (for example `r_w1`,
`c_iw1`, `abs`) to the paper's symbols (R_e1, C_i1, β_sol).

## Citation

If you use this repository, please cite the paper above. `CITATION.cff`
holds the same reference in machine-readable form.

## Licence and credits

The code in this repository is released under the MIT licence; see
[`LICENSE`](LICENSE). Third-party software and data are listed in
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

The legacy pipeline builds on MPCPy, developed at Lawrence Berkeley National
Laboratory ([lbl-srg/MPCPy](https://github.com/lbl-srg/MPCPy)), through a
modified version ([mildwall/MPCPy](https://github.com/mildwall/MPCPy),
branch `Improvement`), and on JModelica.org and the Modelica Buildings
Library. The open runtime uses CasADi, IPOPT and MUMPS.

Computations for the committed runs used the UCL Myriad High Performance
Computing Facility (Myriad@UCL), and associated support services.

Questions and problem reports are welcome as GitHub issues.
