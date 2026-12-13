# greybox-rc-pipeline

This repository compares grey-box thermal model structures on a single building's data.

A grey-box thermal model predicts a building's indoor zone-air temperature with a small network of thermal resistances, R, and thermal capacitances, C. Resistances represent how slowly heat passes through walls or air leaks. Capacitances represent how much heat the walls, interior mass, and room air store. Physics defines the network layout, and parameter identification fits the R and C values from data. You can draw that RC network in many ways, so this repository asks:

> Which design choices of a single-zone RC model matter for its prediction
> accuracy, and what do they cost to identify?

The pipeline builds 116 RC model configurations from five design choices. For each configuration, it identifies the parameters on a training week. It then evaluates prediction accuracy on the following test week and records the solver time. The published paper describes the full method.

Chen, G., Korolija, I., & Rovas, D. (2026). Evaluating single-zone grey-box
thermal models: Impact of model structure on prediction accuracy and
computational cost. *Energy and Buildings*, 357, 117139.
https://doi.org/10.1016/j.enbuild.2026.117139

The paper's experiment solved 33,408 identification problems. It ran all 116 configurations across 48 training weeks in six building and climate scenarios. Those six scenarios cover four BESTEST building cases in Denver, plus Case 900 in London and Barcelona. The public data deposit is at [doi:10.5522/04/30082495](https://doi.org/10.5522/04/30082495).

Notebook 05 recomputes the paper's results from two local sources. It reads copies of the required deposit files in `results/paper_ucl_rdr/`, along with one derived file of per-run test-week sums and solver times in `results/paper_derived/`. That derived file is not part of the public deposit. The script `scripts/paper_test_week_sums.py` built it for this repository from the paper's processed tables, which are not public. Recomputing the R² values in Tables 4 and 5 and the solver times in Table 5 and Figure 13 requires this derived file. Figures 7 and 9 also use the Denver weather file and the solar input in `data/`.

This repository also includes 232 earlier runs of BESTEST Case 900. Notebook 04 uses those 232 runs to demonstrate the pipeline.

## Main results of the paper

Notebook 05 recomputes all numbers below from the paper's per-run data. BESTEST cases are standard single-zone test buildings. Their reference data come from building simulations, not from measurements.

The first table shows how each of the five design choices affects zone-air temperature prediction error, measured as test-week root mean square error in kelvin. Each row pools all six scenarios and lists the median RMSE for every value of that choice. The paper does not print these pooled medians.

| Design choice | Median test-week RMSE (K) |
|---|---|
| Envelope capacitances N_e | 0: 1.98, 1: 1.23, 2: 1.21, 3: 1.29 |
| Interior capacitances N_i | 0: 1.48, 1: 1.31, 2: 1.33 |
| Node receiving the solar gains n_sol | zone: 1.64, envelope: 1.03, interior: 1.17 |
| Infiltration resistance i_inf | without R_inf: 1.36, with R_inf: 1.37 |
| Solar input α_rad | simulated solar gains (Real): 1.20, global horizontal irradiance (GHI): 1.53 |

Within the table, the highest median errors appear when a model omits envelope capacitance for the outer walls, puts solar gains on the room-air zone node, or uses GHI instead of simulated solar gains. Adding an infiltration resistance for outdoor air leakage lowers the median RMSE in five scenarios, but raises it in Case 980. Pooled across all six scenarios, that choice changes the median little. Figure 8 of the paper shows the same design choices for each scenario.

The second table reproduces Table 5 of the paper. Every value matches the published table at its printed precision. It compares four ways of choosing a model against the baseline of all 116 configurations. Each cell reports the median [minimum, maximum] across the six scenarios. Solver time sums all starts of one identification. In row 4, solver time sums over every plausible model in a week, because finding the best structure requires identifying all of them.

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

Table 5 shows the trade-off between accuracy and solver time. Choosing a new structure each week gives the lowest RMSE, but raises the median solver time from 4.7 minutes for the recommended structures to 149.9 minutes. That is about 32 times longer, which the paper calls "approximately thirty-fold".

Run notebook 05 to reproduce both tables and Figure 13. It reads only files in this repository and finishes in under a minute:

```
jupyter nbconvert --to notebook --execute --inplace notebooks/05_paper_results.ipynb
```

Notebook 05 prints every value from Tables 4 and 5, plus every number that the paper's text quotes, next to the paper's published value. For Figures 7 to 13, it compares each recomputed value against the deposit's figure file, then reports how many values differ and the largest difference. The notebook ends with a list of every difference.

## Notebooks

All five notebooks include their saved outputs, so you can read them on GitHub without running any code. Each notebook reads only files inside this repository.

| Notebook | Content |
|---|---|
| [01_rc_model_definition](notebooks/01_rc_model_definition.ipynb) | Five design choices, 116 configurations, RC networks, and parameters, checked against the Modelica classes |
| [02_data_generation](notebooks/02_data_generation.ipynb) | Reference data for BESTEST Case 900 simulated in BOPTEST, a building simulation framework for testing controllers, plus the weather file, two periods, and run grid |
| [03_model_identification](notebooks/03_model_identification.ipynb) | Step-by-step parameter identification for one run, comparing the legacy pipeline and the open runtime |
| [04_results_analysis](notebooks/04_results_analysis.ipynb) | Pipeline demonstrator covering accuracy and solver time for the 232 committed runs, plus checks of the open runtime against them |
| [05_paper_results](notebooks/05_paper_results.ipynb) | Recomputed Tables 4 and 5 and Figures 7 to 13 from copies of the public data deposit and the non-deposit derived file, checked against the paper |

The reference data come from building simulations, not measurements from a real building. This repository does not validate any model on measured data.

## What you can run without JModelica

A Python 2.7 pipeline produced the 232 committed runs using JModelica.org, a Modelica simulation and optimization tool that is no longer maintained. The "Legacy pipeline" section below documents that setup. Everything in this section needs only Python 3.11 and packages from PyPI.

```
conda env create -f environment/environment.yml
conda activate greybox-pipeline
```

Without conda, install the packages with `python -m pip install -r environment/requirements.txt`.

### Run the notebooks

Start JupyterLab from the repository root to open or re-run the notebooks:

```
jupyter lab notebooks/
```

### Use the open runtime in `src/greybox/`

The open runtime in `src/greybox/` implements the RC models and parameter identification in plain Python 3. It uses CasADi with IPOPT and the open-source linear solver MUMPS.

Notebook 04 checks how closely the open runtime reproduces the 232 committed runs. Each of those 232 runs stores two predictions, one for the training week and one for the test week, for 464 predictions in total. With the committed parameters and fitted initial node temperatures, the open runtime matches 456 of those 464 predictions within 0.02 K. Re-identifying 28 of the runs with the open runtime produces a training-week RMSE within 0.05 K of the legacy result in every one of them.

### Re-run a 28-case subset

Run this command from the repository root to repeat 28 of the 232 identifications with the open runtime:

```
python scripts/identify_case900.py --test --workers 4
```

Each model name counts its resistances and capacitances, such as 4R3C and 7R6C. The `--test` subset includes one configuration for each of the 12 RC structures, plus the 4R3C and 7R6C models with solar gains on the interior node. It runs each of those configurations on both weeks from the 232-run grid. The script writes its output to `results/case900_open/`, which already contains the committed output of this command.

On a 16-thread desktop with 12 workers, the 28 runs took 20 minutes. Most single runs take under a minute, and the slowest took about 20 minutes. Dropping `--test` repeats all 232 runs and takes hours.

The Python snippet below shows a minimal run of the open runtime:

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

The code in `src/pipeline/`, `src/mopy/`, and `models/` produced the committed runs in `results/case900_peak/`. This repository keeps that code as it ran. The legacy pipeline uses Python 2.7, a modified MPCPy 0.1.0, JModelica.org revision r14023, and IPOPT 3.12.4 with the HSL solver MA57.

It ran inside an Apptainer container on UCL's Myriad cluster, with one array task for each configuration file in `configs/`. `environment/apptainer_setup.md` records the container build steps, and `scripts/submit_job_standard.sh` and `scripts/bash.sh` are the job scripts. Notebook 03 explains the three stages of each run and how the open runtime differs from the legacy pipeline.

## Repository layout

| Folder | Content |
|---|---|
| `configs/` | Run lists and per-task configuration files for the legacy pipeline |
| `data/` | Reference data, weather file, parameter bounds, and base values |
| `docs/` | Notation mapping between legacy names and paper symbols, plus figures for this page |
| `environment/` | Python 3 environment files and notes on the legacy container |
| `models/` | Modelica library `RC_BESTEST_int.mo` defining the RC models |
| `notebooks/` | Notebooks 01 to 05 and helper modules `notation.py`, `analysis.py`, and `paper.py` |
| `results/paper_ucl_rdr/` | Copies of the paper's data deposit files that notebook 05 reads, with `MANIFEST.md` and MD5 checksums |
| `results/paper_derived/` | Per-run solver times and test-week sums needed for R² and solver times in notebook 05, derived for this repository and not part of the deposit, with `MANIFEST.md` |
| `results/case900_peak/` | Raw output of the 232 legacy runs, with `MANIFEST.md` |
| `results/case900_data_peak/` | The same 232 runs gathered into tables, with the scripts that built them |
| `results/case900_open/` | Subset of 28 runs from `scripts/identify_case900.py --test` with the open runtime |
| `scripts/` | Legacy HPC job scripts, `identify_case900.py` for the open runtime, and `paper_test_week_sums.py`, which built `results/paper_derived/` |
| `src/pipeline/`, `src/mopy/` | Legacy identification pipeline in Python 2.7 and Python 3 |
| `src/greybox/` | Open Python 3 runtime |

`docs/notation_mapping.md` maps legacy code names such as `r_w1`, `c_iw1`, and `abs` to the paper's symbols R_e1, C_i1, and β_sol.

## Citation

If you use this repository, please cite the paper listed at the top of this page. `CITATION.cff` stores the same reference in machine-readable form.

## Licence and credits

This repository releases its code under the MIT licence in [`LICENSE`](LICENSE). [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all third-party software and data.

The legacy pipeline builds on MPCPy from Lawrence Berkeley National Laboratory at [lbl-srg/MPCPy](https://github.com/lbl-srg/MPCPy). It runs a modified version on the `Improvement` branch at [mildwall/MPCPy](https://github.com/mildwall/MPCPy), alongside JModelica.org and the Modelica Buildings Library. The open runtime uses CasADi, IPOPT, and MUMPS.

Computations for the committed runs used the UCL Myriad High Performance Computing Facility (Myriad@UCL), and associated support services.

Please open a GitHub issue with any questions or problem reports.
