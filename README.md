# greybox-rc-pipeline

Reproducibility compendium and Python 3 identification runtime for single-zone grey-box RC building thermal models.

[![Paper DOI](https://img.shields.io/badge/Paper%20DOI-10.1016%2Fj.enbuild.2026.117139-0b5cad)](https://doi.org/10.1016/j.enbuild.2026.117139)
[![Dataset DOI](https://img.shields.io/badge/Dataset%20DOI-10.5522%2F04%2F30082495-2b7a78)](https://doi.org/10.5522/04/30082495)
[![Python 3.11](https://img.shields.io/badge/Python-3.11-3776ab)](environment/environment.yml)
[![MIT Licence](https://img.shields.io/badge/Licence-MIT-4b5563)](LICENSE)

Single-zone grey-box thermal models predict indoor zone-air temperature with a low-order network of thermal resistances (R) and capacitances (C). Building physics defines the network structure, and parameter identification fits the R and C values from data. This repository accompanies [Chen, Korolija, and Rovas (2026)](https://doi.org/10.1016/j.enbuild.2026.117139), which evaluates 116 RC model configurations across 33,408 weekly identification problems to compare test-week prediction accuracy against solver time. The repository contains three components:

- **Paper reproduction.** `notebooks/05_paper_results.ipynb` recomputes Tables 4 and 5 and Figures 7 to 13 from local repository files in under a minute and checks every value against the published paper.
- **Python 3 runtime.** `src/greybox/` implements the RC models and parameter identification in plain Python 3 with CasADi, IPOPT, and MUMPS. Against the archived HPC runs, it matches 456 of 464 predictions within 0.02 K and reproduces 28 of 28 re-identified runs within 0.05 K training-week RMSE and 26 of 28 within 0.05 K test-week RMSE.
- **Archived legacy pipeline.** `src/pipeline/`, `src/mopy/`, and `models/` keep the Python 2.7, JModelica.org, and MPCPy HPC workflow as it ran, alongside 232 committed BESTEST Case 900 demonstrator runs for provenance.

## Quick start

Everything in this section requires Python 3.11 and packages from PyPI.

### Install

```bash
conda env create -f environment/environment.yml
conda activate greybox-pipeline
```

Without conda, install the dependencies with pip:

```bash
python -m pip install -r environment/requirements.txt
```

### Reproduce paper tables and figures

Run Notebook 05 from the repository root to recompute Tables 4 and 5 and Figures 7 to 13. It reads only files in this repository and finishes in under a minute:

```bash
jupyter nbconvert --to notebook --execute --inplace notebooks/05_paper_results.ipynb
```

### Open interactive notebooks

All five notebooks include saved outputs viewable on GitHub without running any code. Start JupyterLab from the repository root to edit or re-run them locally:

```bash
jupyter lab notebooks/
```

### Run the Python 3 identification API

The snippet below identifies a 4R3C model on one training week of BESTEST Case 900 with the Python 3 runtime:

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

Run the command below from the repository root to repeat the 28-case Case 900 benchmark subset:

```bash
python scripts/identify_case900.py --test --workers 4
```

This 28-case subset took 43 minutes with 8 workers on a 16-thread desktop that also ran other jobs. See [Architecture and validation](#architecture-and-validation) for subset composition, per-run timings, and validation against the legacy runs.

## Key results

The paper's experiment solved 33,408 identification problems across 116 configurations built from five structural design choices, 48 weekly training windows, and six simulated building and climate scenarios. Those six scenarios cover four BESTEST building cases in Denver, plus Case 900 in London and Barcelona. For each run, the pipeline identifies parameters on a training week, evaluates zone-air temperature prediction accuracy on the following test week, and records solver time. BESTEST cases are standard single-zone test buildings whose reference data come from building simulations, not measurements. Notebook 05 recomputes every number below from the paper's per-run data.

### Model selection trade-off

The table below reproduces Table 5 of the paper. Every value matches the published table at its printed precision. It compares four model-selection steps against the baseline of all 116 configurations. Each cell reports the median [minimum, maximum] across the six scenarios. Solver time sums all starts of one identification. In row 4, solver time sums over every plausible model in a week, because finding the best structure requires identifying all of them.

| Approach | RMSE (K) | R² | Solver time (min) |
|---|---|---|---|
| Baseline: all configurations | 1.53 [0.47, 4.65] | 0.74 [-3.53, 0.99] | 7.1 [0.4, 136.3] |
| 1. Plausible model | 0.77 [0.47, 1.57] | 0.93 [-0.13, 0.99] | 8.3 [1.1, 73.8] |
| 2. Proper complexity | 0.76 [0.47, 1.17] | 0.94 [0.29, 0.99] | 6.2 [1.6, 73.8] |
| 3. Recommended structure | 0.66 [0.47, 1.00] | 0.95 [0.79, 0.99] | 4.7 [1.6, 28.4] |
| 4. Optimal structure | 0.41 [0.37, 0.68] | 0.98 [0.93, 0.99] | 149.9 [73.6, 435.1] |

1. A plausible model has at least one envelope capacitance, places solar gains on the envelope or interior node, uses simulated solar gains as input, and includes an infiltration resistance in every scenario except Case 980.
2. Proper complexity keeps only the plausible models that have three or four capacitances, written as 3C and 4C.
3. The recommended structures are the three best models from step 2 in Case 900, which are (N_e, N_i, n_sol) = (2, 1, envelope), (2, 0, envelope), and (1, 1, interior).
4. The optimal structure is the plausible model with the lowest test-week RMSE in each week. Finding it requires identifying every plausible model for that week, which explains the higher solver time.

![Test-week RMSE against solver time, by approach and scenario](docs/figures/paper_fig13_accuracy_time.png)

Notebook 05 recomputes Figure 13 of the paper above, with one panel for each scenario. Every point plots a mean test-week RMSE against a mean solver time. The points show the baseline of all configurations, each of the eight 3C and 4C structures among the plausible models, and the optimal structure. Diamonds mark the three recommended structures. The optimal structure's time equals the total solver time of all plausible models in a week. As in the paper, the plausible-model step has no point on the plot.

The three recommended 3C and 4C structures cut median test-week RMSE from 1.53 K to 0.66 K and reduce median solver time from 7.1 minutes to 4.7 minutes. Choosing a new optimal structure each week lowers median RMSE further to 0.41 K, at a median solver time of 149.9 minutes. That is about 32 times longer than the recommended structures, which the paper calls "approximately thirty-fold".

### Design-choice sensitivity

The table below shows how each of the five design choices affects zone-air temperature prediction error, measured as test-week root mean square error in kelvin. Each row pools all six scenarios and lists the median RMSE for every value of that choice. The paper does not print these pooled medians.

| Design choice | Median test-week RMSE (K) |
|---|---|
| Envelope capacitances N_e | 0: 1.98, 1: 1.23, 2: 1.21, 3: 1.29 |
| Interior capacitances N_i | 0: 1.48, 1: 1.31, 2: 1.33 |
| Node receiving the solar gains n_sol | zone: 1.64, envelope: 1.03, interior: 1.17 |
| Infiltration resistance i_inf | without R_inf: 1.36, with R_inf: 1.37 |
| Solar input α_rad | simulated solar gains (Real): 1.20, global horizontal irradiance (GHI): 1.53 |

Omitting envelope capacitance for the outer walls, placing solar gains on the room-air zone node, or using GHI instead of simulated solar gains raises median error. Adding an infiltration resistance for outdoor air leakage lowers median RMSE in five scenarios, but raises it in Case 980. Pooled across all six scenarios, that choice changes the median little. Figure 8 of the paper shows the same design choices for each scenario.

## Notebooks

All five notebooks store their saved outputs and read only files inside this repository.

| Notebook | Content |
|---|---|
| [01_rc_model_definition](notebooks/01_rc_model_definition.ipynb) | Five design choices, 116 configurations, RC networks, and parameters, checked against the Modelica classes |
| [02_data_generation](notebooks/02_data_generation.ipynb) | Reference data for BESTEST Case 900 simulated in BOPTEST, a building simulation framework for testing controllers, plus the weather file, two periods, and run grid |
| [03_model_identification](notebooks/03_model_identification.ipynb) | Step-by-step parameter identification for one run across both the legacy pipeline and the Python 3 runtime |
| [04_results_analysis](notebooks/04_results_analysis.ipynb) | Pipeline demonstrator for accuracy and solver time across the 232 committed Case 900 runs, plus validation checks of the Python 3 runtime against them |
| [05_paper_results](notebooks/05_paper_results.ipynb) | Recomputed Tables 4 and 5 and Figures 7 to 13 from copies of the public data deposit and the non-deposit derived file, checked against the paper |

## Architecture and validation

### Python 3 runtime (`src/greybox/`)

The Python 3 runtime in `src/greybox/` implements the RC models and parameter identification in plain Python 3. It uses CasADi with IPOPT and the open-source linear solver MUMPS, and requires only Python 3.11 and packages from PyPI.

Notebook 04 validates the Python 3 runtime against the 232 committed legacy runs. Each run stores two predictions, one for the training week and one for the test week, for 464 predictions in total. With the committed parameters, and initial node temperatures fitted within 250 to 340 K, the Python 3 runtime matches 456 of those 464 predictions within 0.02 K. When it estimates the initial node temperatures itself from the day before each week, it matches 412 within 0.02 K, among them the other eight, and 453 within 0.1 K.

The Python 3 runtime counts the training error as JModelica did, at three weighted points in every hour (Notebook 03). Re-identifying 28 of the runs with it produces a training-week RMSE within 0.05 K of the legacy result in every one of them. The test-week RMSE is within 0.01 K in 23 runs and within 0.05 K in 26. In the other two, the Python 3 runtime found a better optimum on the training week.

The tests in `tests/` check the points and weights of the training error, compare the objective with the values stored by six legacy runs, and check that a failed identification stops with an error. They take a few seconds:

```bash
python -m unittest discover tests
```

The `--test` flag in `scripts/identify_case900.py` defines that 28-case benchmark subset. Each model name counts its resistances and capacitances, such as 4R3C and 7R6C. The subset includes one configuration for each of the 12 RC structures, plus the 4R3C and 7R6C models with solar gains on the interior node, and runs each configuration on both weeks from the 232-run grid. The script writes its output to `results/case900_open/`, which already contains the committed output of this command. Of these 28 runs, 20 took under a minute, and the slowest took 43 minutes. Dropping `--test` repeats all 232 runs and takes hours.

### Archived legacy HPC pipeline

The code in `src/pipeline/`, `src/mopy/`, and `models/` produced the 232 committed runs in `results/case900_peak/` and remains in this repository as it ran. The legacy pipeline uses Python 2.7, a modified MPCPy 0.1.0, JModelica.org revision r14023, and IPOPT 3.12.4 with the HSL solver MA57. JModelica.org is a Modelica simulation and optimization tool that is no longer maintained.

It ran inside an Apptainer container on UCL's Myriad cluster, with one array task for each configuration file in `configs/`. `environment/apptainer_setup.md` records the container build steps, and `scripts/submit_job_standard.sh` and `scripts/bash.sh` are the job scripts. Notebook 03 explains the three stages of each run and how the Python 3 runtime differs from the legacy pipeline.

## Data provenance and scope

All reference data in this repository come from building energy simulations, not measurements from a real building. This repository does not validate any model on measured data.

Notebook 05 recomputes the paper's results from three local sources inside this repository:

| Local path | Source and role |
|---|---|
| `results/paper_ucl_rdr/` | Local copies of the required files from the public data deposit at [doi:10.5522/04/30082495](https://doi.org/10.5522/04/30082495), with `MANIFEST.md` and MD5 checksums |
| `results/paper_derived/` | One derived file of per-run test-week sums and solver times built by `scripts/paper_test_week_sums.py` from the paper's processed tables, which are not public. This file is not part of the public deposit, and recomputing the R² values in Tables 4 and 5 and the solver times in Table 5 and Figure 13 requires it |
| `data/` | Denver weather file and solar input used by Figures 7 and 9, alongside reference data, parameter bounds, and base values |

Notebook 05 prints every value from Tables 4 and 5, plus every number that the paper's text quotes, next to the paper's published value. For Figures 7 to 13, it compares each recomputed value against the deposit's figure file, reports how many values differ and the largest difference, and ends with a list of every difference.

This repository also includes 232 earlier runs of BESTEST Case 900 in `results/case900_peak/` and `results/case900_data_peak/`. Notebook 04 uses those 232 runs to demonstrate the pipeline and validate the Python 3 runtime.

## Repository layout

| Path | Content |
|---|---|
| `configs/` | Run lists and per-task configuration files for the legacy pipeline |
| `data/` | Reference data, weather file, parameter bounds, and base values |
| `docs/` | Notation mapping between legacy names and paper symbols, plus figures for this page |
| `environment/` | Python 3 environment files and notes on the legacy container |
| `models/` | Modelica library `RC_BESTEST_int.mo` that defines the RC models |
| `notebooks/` | Notebooks 01 to 05 and helper modules `notation.py`, `analysis.py`, and `paper.py` |
| `results/paper_ucl_rdr/` | Public deposit copies read by Notebook 05, with `MANIFEST.md` and MD5 checksums |
| `results/paper_derived/` | Non-deposit derived test-week sums and solver times for Notebook 05, with `MANIFEST.md` |
| `results/case900_peak/` | Raw output of the 232 legacy runs, with `MANIFEST.md` |
| `results/case900_data_peak/` | The same 232 runs gathered into tables, with the scripts that built them |
| `results/case900_open/` | Subset of 28 runs from `scripts/identify_case900.py --test` with the Python 3 runtime |
| `scripts/` | Legacy HPC job scripts, `identify_case900.py`, and `paper_test_week_sums.py` |
| `src/pipeline/`, `src/mopy/` | Archived legacy identification pipeline in Python 2.7 and Python 3 |
| `src/greybox/` | Standalone Python 3 runtime |
| `tests/` | Tests of the Python 3 runtime |

`docs/notation_mapping.md` maps legacy code names such as `r_w1`, `c_iw1`, and `abs` to the paper's symbols R_e1, C_i1, and β_sol.

## Citation

If you use this repository, please cite the accompanying paper:

> Chen, G., Korolija, I., & Rovas, D. (2026). Evaluating single-zone grey-box thermal models: Impact of model structure on prediction accuracy and computational cost. *Energy and Buildings*, 357, 117139. https://doi.org/10.1016/j.enbuild.2026.117139

```bibtex
@article{chen2026evaluating,
  author  = {Chen, Guokai and Korolija, Ivan and Rovas, Dimitrios},
  title   = {Evaluating single-zone grey-box thermal models: Impact of model structure on prediction accuracy and computational cost},
  journal = {Energy and Buildings},
  volume  = {357},
  pages   = {117139},
  year    = {2026},
  doi     = {10.1016/j.enbuild.2026.117139}
}
```

`CITATION.cff` stores the same reference in machine-readable form.

## Licence and acknowledgements

This repository releases its code under the MIT licence in [`LICENSE`](LICENSE). [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all third-party software and data.

The legacy pipeline builds on MPCPy from Lawrence Berkeley National Laboratory at [lbl-srg/MPCPy](https://github.com/lbl-srg/MPCPy). It runs a modified version on the `Improvement` branch at [mildwall/MPCPy](https://github.com/mildwall/MPCPy), alongside JModelica.org and the Modelica Buildings Library. The Python 3 runtime uses CasADi, IPOPT, and MUMPS.

Computations for the committed runs used the UCL Myriad High Performance Computing Facility (Myriad@UCL) and associated support services.

Please open a GitHub issue with any questions or problem reports.
