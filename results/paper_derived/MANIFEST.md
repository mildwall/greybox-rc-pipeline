# MANIFEST: paper_derived

One file derived from the runs of the paper, for two quantities that the
public data deposit (doi:10.5522/04/30082495) does not hold per run: the
sums of the test-week series that the global R2 needs, and the solver time
of all starts of each run (`Total_Time`). Notebook 05 reads it for the R2
in Tables 4 and 5 and the solver time in Table 5 and Fig. 13. It holds one
row for each of the 33,408 runs of the deposit's
`combined_rmse_filtered.csv`, and no other run.

The deposit has two other per-run times, and neither is `Total_Time`:

- `elapsed_time` in `combined_rmse_filtered.csv` is the wall-clock time the
  pipeline measured around the whole multi-start parameter estimation
  (`Time_*.csv`, see `src/pipeline/GB_simulate.py`). It includes more than
  the solver; its median is about eight times `Total_Time`.
- `Solve Time` in the six `*_computational_cost.csv` files is the solver
  time of one start, not of all starts (see the MANIFEST in
  `results/paper_ucl_rdr/`).

## Source

Built by `scripts/paper_test_week_sums.py` from the processed tables of the
paper's analysis: `df_time.pkl` (the stored test-week series of each run)
and `df_est_data.pkl` (the multi-start statistics of each run) of the six
scenario folders. These tables were made from the raw output of the runs by
the analysis' `import_data.py`. They are not public and are not in this
repository. The script keeps only the runs listed in the deposit's
`combined_rmse_filtered.csv`, whose path it is given. Running it again on
the same inputs gives a byte-identical file:

```
python scripts/paper_test_week_sums.py <folder with the six scenario folders> results/paper_ucl_rdr/combined_rmse_filtered.csv
```

This file is not part of the deposit; it was made for this repository.

## Licence and authors

The runs are those of the paper by Guokai Chen, Ivan Korolija and Dimitrios
Rovas: Evaluating single-zone grey-box thermal models: Impact of model
structure on prediction accuracy and computational cost. *Energy and
Buildings*, 357, 117139 (2026), https://doi.org/10.1016/j.enbuild.2026.117139.
Their published data (doi:10.5522/04/30082495) are under CC BY 4.0, and this
file is released under the same licence, Creative Commons Attribution 4.0
International, https://creativecommons.org/licenses/by/4.0/. Cite the paper
and the deposit when you use it.

## Integrity

`MD5SUMS.txt` holds the MD5 checksum of the file. From this folder:

```
md5sum -c MD5SUMS.txt
```

`.gitattributes` stops git from changing line endings on checkout.

## The file

`test_week_sums.csv`: 4,435,152 bytes, 33,408 rows, one per run of the
deposit's `combined_rmse_filtered.csv` (5,568 per scenario: 116
configurations and 48 weeks). Rows are sorted by scenario (in the order
below), then by the codes of structure, solar input, solar node and
infiltration, then by start day.

| Column | Meaning |
|---|---|
| `Scenario` | `Baseline` (Case 900, Denver), `Case920`, `Case600`, `Case980`, `Barcelona` (Case 900), `London` (Case 900), as in the deposit's files |
| `Case` | BESTEST case: `Case900`, `Case920`, `Case600` or `Case980` |
| `Weather Location` | Weather file: `DRYCOLD` (Denver), `Barcelona+081810+IWEC` or `LondonGatwick` |
| `Model Complexity` | RC structure, legacy code, for example `C3_G` (N_e = 1, N_i = 1); see `docs/notation_mapping.md` |
| `Radiative Input` | Solar input α_rad: `actrad` (Real) or `glo` (GHI) |
| `Solar Node` | Node of the solar gains n_sol: `sinzon` (zone), `sinext` (envelope), `sinint` (interior) |
| `Internal Gain` | `ful` in every run |
| `Infiltration` | `sininf` (with R_inf) or `noinf` (without) |
| `Train Day` | Days of training data: `7` in every run |
| `Start Day` | Day of 2018 on which the training week ends and the test week starts |
| `n` | Number of compared samples in the test week (169 hourly values in every run) |
| `sum_y` | Sum of the reference zone-air temperature y over those samples, K |
| `sum_y2` | Sum of y squared, K² |
| `sse` | Sum of squared errors, prediction minus reference, K² |
| `Total_Time` | Solver time of all starts of the run, s, as recorded in the run's multi-start statistics (`Total_Time` in `df_est_data.pkl`) |

The deposit's files label the design choices differently (for example
`1C_1C`, `Real`, `$n_\mathrm{int}$`); `notebooks/paper.py` maps the codes
above to those labels to join the two.

### Alignment rule

The prediction is stored hourly and the reference every 10 minutes. As in
the paper's analysis, the two series of each run are aligned with
`est.align(mea, join='inner')`, so only the 169 hourly timestamps of the
test week, from its first to its last hour, are compared. The sums are
taken over those aligned samples.

### Global R2 from the sums

For any set of runs, sum each column over the set. Then

```
SSE = sum of sse
SST = sum of sum_y2 - (sum of sum_y)**2 / (sum of n)
R2  = 1 - SSE / SST
```

This is the paper's global R2 (Eq. 7): the series of all runs in the set
are pooled, and the mean of the reference is that of the pooled series. It
equals the R2 that the analysis computed with scikit-learn's `r2_score` on
the concatenated series. Before this file was committed, the two were
compared on six single configurations, one in each scenario, and on all
runs of two scenarios: the largest difference was 2.5e-12. The test-week
RMSE of one run is `sqrt(sse / n)`; notebook 05 checks it against the
deposit's RMSE of every run.

## Left out, and why

- Runs that the deposit leaves out. The analysis drops two extreme weeks
  per scenario (`EXTREME_DAYS` in its data loader). The processed tables of
  four scenarios hold them, and the builder leaves out their 884 runs, so
  the file adds no run to the deposit: Case 600 (start days 60 and 290,
  232 runs), Case 980 (290 and 342, 232 runs), Case 900 in Barcelona (31
  and 281, 232 runs) and Case 900 in London (232 and 347, 188 runs). The
  tables of Case 900 and Case 920 in Denver hold only their 48 weeks.
- In London, 44 more runs of the same two weeks have multi-start statistics
  but no stored series, so they have no sums either.
- The training-week series, the predictions themselves and the identified
  parameters are not kept: the paper's results do not need them, and they
  would make the file much larger.
