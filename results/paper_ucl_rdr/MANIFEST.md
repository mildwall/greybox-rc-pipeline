# MANIFEST: paper_ucl_rdr

Copies of ten of the 25 files of the public data deposit of the paper.
Notebook 05 reads them to recompute the paper's Tables 4 and 5 and the
values behind Figs. 7 to 13.

## Source

Chen, G., Korolija, I., & Rovas, D. (2026). Data for "Evaluating
single-zone grey-box thermal models: Impact of model structure on
prediction accuracy and computational cost". University College London.
Dataset, version 1, published 16 February 2026.
https://doi.org/10.5522/04/30082495

The paper they belong to: Chen, G., Korolija, I., & Rovas, D. (2026).
Evaluating single-zone grey-box thermal models: Impact of model structure on
prediction accuracy and computational cost. *Energy and Buildings*, 357,
117139. https://doi.org/10.1016/j.enbuild.2026.117139

## Licence

Creative Commons Attribution 4.0 International (CC BY 4.0),
https://creativecommons.org/licenses/by/4.0/. The files are copied without
change, under the deposit's own file names. The deposit stores its files in
one flat folder, as here.

## Integrity

Each file is byte-identical to the deposit. `MD5SUMS.txt` lists the MD5
checksums that the deposit publishes for these files. From this folder:

```
md5sum -c MD5SUMS.txt
```

Notebook 05 runs the same check before it reads anything. `.gitattributes`
stops git from changing line endings on checkout, so the copies stay
byte-identical on every platform.

## Files

All files are CSV. The scenario names are those of the authors' analysis:
`Baseline` is Case 900 in Denver; `Case920`, `Case600` and `Case980` are the
other BESTEST cases in Denver; `Barcelona` and `London` are Case 900 with
those weather files. Labels such as `$n_\mathrm{int}$` are LaTeX labels of
the design choices; `docs/notation_mapping.md` gives the paper's notation.

| File | Bytes | Rows | What it holds | Paper result it backs |
|---|---:|---:|---|---|
| `combined_rmse_filtered.csv` | 4,863,690 | 33,408 | One row per run of the six scenarios: design choices, training week, training and test-week RMSE in K (`training`, `validation`) | Tables 4 and 5, Figs. 8, 10, 12 and 13 |
| `figure_7.csv` | 24,381 | 318 | Weekly and smoothed outdoor temperature and GHI of Denver, London and Barcelona | Fig. 7 |
| `figure_8_stats.csv` | 17,994 | 84 | Box statistics of each box of Fig. 8 | Fig. 8 |
| `figure_9.csv` | 318,729 | 3,713 | Median and quartiles of the predictions in the week from 8 December, Case 900, and the weather of that week | Fig. 9 |
| `figure_10_stats.csv` | 744 | 6 | Test-week RMSE statistics by number of capacitances, Set 1 | Fig. 10 |
| `figure_11_raw_data.csv` | 2,838,893 | 22,272 | One row per run of Set 1: convergence rate, optimality rate, solver time of the best start and of all starts, test-week RMSE | Fig. 11 |
| `figure_11_stats.csv` | 2,329 | 6 | Statistics of the columns above by number of capacitances | Fig. 11 |
| `figure_12_raw_data.csv` | 15,116 | 192 | The best run of each week of Set 1 | Fig. 12 |
| `figure_12_stats.csv` | 634 | 12 | Share of the weeks in which each value of each design choice was best | Fig. 12 |
| `figure_13.csv` | 5,852 | 66 | Mean RMSE, mean solver time and global R2 per scenario and modelling approach | Fig. 13, Table 4 |

`combined_rmse_filtered.csv` holds the runs after the analysis' standard
filter: 7 training days, no GHI+DNI solar input, and in each scenario two
extreme weeks left out, which leaves 48 weeks. Its row count is
6 scenarios x 48 weeks x 116 configurations.

## Left out, and why

The other 15 files of the deposit are not copied, because notebook 05 does
not need them:

- `combined_time_filtered.csv` (71 MB, over the 10 MB limit for one file).
  Its time-series columns were written by pandas printing a data frame,
  which keeps only the first and last five rows of each series. It
  therefore cannot give the global R2 of the paper. The derived file in
  `results/paper_derived/` replaces it for that purpose.
- `figure_8_raw_data.csv` (35.8 MB, over the limit). Notebook 05
  recomputes these values from `combined_rmse_filtered.csv` and compares
  their statistics with `figure_8_stats.csv`.
- `figure_10_raw_data.csv`. Notebook 05 recomputes Fig. 10 from
  `combined_rmse_filtered.csv`.
- `baseline_rmse_filtered.csv`, `case600_rmse_filtered.csv`,
  `case920_rmse_filtered.csv`, `case980_rmse_filtered.csv`,
  `barcelona_rmse_filtered.csv` and `london_rmse_filtered.csv`: one
  scenario each of `combined_rmse_filtered.csv`.
- The six `*_computational_cost.csv` files (about 3.5 MB together). They
  hold one row per run, 34,292 rows, including the extreme weeks that
  `combined_rmse_filtered.csv` leaves out. Columns: `Optimization Status`,
  `Iterations`, `Objective Value`, `Solve Time` (s), then the run's keys
  `Case`, `Model Complexity`, `Radiative Input`, `Solar Node`,
  `Internal Gain`, `Infiltration`, `Start Day`, `Weather Location` and
  `Train Day`, in the codes of the processed tables. The four statistics
  are those the pipeline writes after the multi-start loop
  (`get_optimization_statistics()` in `src/pipeline/GB_simulate.py`), that
  is, of the last start solved. In each of the 232 runs committed in
  `results/case900_peak/`, made with the same pipeline, they equal those of
  the last of the 21 starts. So `Solve Time` is the solver time of one
  start. It is neither the time of all starts (`Total_Time`, in
  `results/paper_derived/`) nor that of the best start (`Solve Time` in
  `figure_11_raw_data.csv`): in Set 1, only 17 of the 22,272 values
  appear among the best-start times. They cannot check the two solver
  numbers of the paper that notebook 05 leaves unchecked. The paper's 7
  failed problems are counted, in the analysis script, from the status of
  each run's best start; these files hold the last start's status instead
  (95 runs of the 33,408 are not `Solve_Succeeded` or
  `Solved_To_Acceptable_Level`, 60 in Set 1, where the best start's status
  gives 4). The 98.88% convergence needs the share of converged starts of
  each run, which they do not hold. So notebook 05 does not use them.

All 25 files are at the DOI above.
