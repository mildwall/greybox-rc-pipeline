# MANIFEST — case900_peak

## Source
Copied from the HPC output folder `HPC_results/result/iden_2025/case900_peak/`
of the original runs.

## Computation date
2026-03-24 (from file modification timestamps)

## File count summary

| Tier | Pattern | Count | Size |
|------|---------|------:|-----:|
| 1 | `Parameters_*.csv` | 232 | 670 KB |
| 1 | `RMSE_training_*.pkl` | 232 | ~1 MB |
| 1 | `RMSE_validation_*.pkl` | 232 | ~1 MB |
| 2 | `Time_*.csv` | 232 | 232 KB |
| 2 | `stats/optimization_stats_*.txt` | 232 | ~1.9 MB |
| 2 | `stats/global_estimate_data_*.txt` | 232 | ~1.8 MB |
| 3 | `train_*_est.pkl` | 232 | 1.9 MB |
| 3 | `train_*_mea.pkl` | 232 | 6.4 MB |
| 3 | `valid_*_est.pkl` | 232 | 1.9 MB |
| 3 | `valid_*_mea.pkl` | 232 | 6.4 MB |
| **Total** | | **2320** | **~24 MB** |

**Excluded:** `train_*.png`, `valid_*.png` (32 MB of plots — regeneratable from PKLs)

## Run count
**232 runs** — matches Ch.4 expectation exactly.

## Known gaps
None. All 232 expected configurations are present.

## index_name format (corrected from handoff)

Filename pattern:
```
Parameters_Case900_<model_complexity>_<radiative_input>_<solar_node>_<internal_gain>_<infiltration>_<timestep>_<weather_location>_<train_day>.csv
```

| Field | Position | Values |
|-------|----------|--------|
| `case_name` | prefix | `Case900` |
| `model_complexity` | f1-f2 | `C1_E`, `C2_E`, `C3_E`, `C4_E`, `C2_G`, `C3_G`, `C4_G`, `C5_G`, `C6_G`, `C21_G`, `C31_G`, `C41_G` (12 values) |
| `radiative_input` | f3 | `glo`, `actrad` |
| `solar_node` | f4 | `sinzon`, `sinint`, `sinext` |
| `internal_gain` | f5 | `ful` |
| `infiltration` | f6 | `noinf`, `sininf` |
| `timestep` | f7 | `42` (peak heating DOY), `244` (peak cooling DOY) |
| `weather_location` | f8 | `DRYCOLD` |
| `train_day` | f9 | `7` |

**Correction from handoff:** `internal_gain` field is `ful` (full internal gains), not `case2`.

## Companion folder

`../case900_data_peak/` contains:
- Aggregated DataFrames: `df_parameter`, `df_rmse`, `df_time`, `df_stats`, `df_est_data` (as `.csv` + `.pkl`)
- Aggregation scripts: `import_data.py`, `rmse_utils.py`

Reviewers can audit the raw-to-aggregated transformation by running:
```bash
python import_data.py -i ../case900_peak -o ./regenerated
```

## Verification checklist

- [x] `ls Parameters_*.csv | wc -l` returns 232
- [x] Sample `Parameters_*.csv` has `Value` column with R in K/W range (~0.4-0.8), C in J/K range (~4000-400000)
- [x] Total staged size ~24 MB (within budget)
