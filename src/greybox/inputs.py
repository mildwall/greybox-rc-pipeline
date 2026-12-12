"""Read the committed BESTEST Case 900 data and build model inputs.

Weather is read from the EPW file the way MPCPy did it for the legacy runs:

* EPW values are hour-ending. The value of hour h is placed at h:00.
* Solar irradiance is moved back by 30 minutes (linear interpolation), as in
  Buildings.BoundaryConditions.WeatherData.ReaderTMY3, so that the value at
  h:00 is the mean of hours h and h + 1.
* The EPW year is replaced by the analysis year, and times are treated as
  local standard time (MPCPy with ``standard_time=True``).

All series are then interpolated linearly onto a regular grid, which is how
JModelica interpolated the inputs when it simulated the models.
"""

from pathlib import Path

import pandas as pd

from .network import AREAS

REPO = Path(__file__).resolve().parents[2]
DATA = REPO / "data"


def read_epw(path=DATA / "weather" / "DRYCOLD.epw", year=2018):
    raw = pd.read_csv(path, skiprows=8, header=None)
    time = pd.to_datetime(dict(year=year, month=raw[1], day=raw[2])) + pd.to_timedelta(raw[3], unit="h")
    weather = pd.DataFrame({"T_out": raw[6].to_numpy() + 273.15,
                            "I_ghi": raw[13].to_numpy().astype(float)}, index=time)
    half_hourly = weather["I_ghi"].resample("30min").interpolate("time")
    weather["I_ghi"] = half_hourly.shift(freq="-30min").reindex(weather.index)
    return weather.dropna()


def read_csv(name):
    return pd.read_csv(DATA / name, index_col="Time", parse_dates=True)


def on_grid(series, grid):
    """Linear interpolation of a series onto the time grid."""
    series = series[~series.index.duplicated()]
    joined = series.reindex(series.index.union(grid)).interpolate("time")
    return joined.loc[grid]


def case900_inputs(start, end, step="10min", areas=AREAS):
    """Inputs and reference zone-air temperature for BESTEST Case 900 in Denver.

    Returns a DataFrame on a regular grid with the columns
    T_out (K), I_ghi (W/m2), Q_sol_real (W), Q_rad (W), Q_conv (W), T_z (K).
    """
    grid = pd.date_range(start, end, freq=step)
    weather = read_epw()
    gains = read_csv("internal/IntGains_Case900_2.csv")
    other = read_csv("internal/OtherInputs_Case900_DRYCOLD_2.csv")
    meas = read_csv("measurement/Measurement_Case900_DRYCOLD_2.csv")

    floor = areas["floor"]
    hvac = meas["conHeat_zone"] - meas["conCool_zone"]
    data = pd.DataFrame(index=grid)
    data["T_out"] = on_grid(weather["T_out"], grid)
    data["I_ghi"] = on_grid(weather["I_ghi"], grid)
    data["Q_sol_real"] = on_grid(other["sol_wal"] + other["sol_flo"] + other["sol_roo"], grid)
    data["Q_rad"] = on_grid(gains["intRad_zone"] * floor, grid)
    data["Q_conv"] = on_grid((gains["intCon_zone"] + gains["intLat_zone"]) * floor + hvac, grid)
    data["T_z"] = on_grid(meas["Tdb_zone"], grid)
    return data


def input_matrix(cfg, data):
    """Columns in the order of network.INPUTS for configuration cfg."""
    solar = data["I_ghi"] if cfg.solar_input == "ghi" else data["Q_sol_real"]
    return pd.concat([data["T_out"], solar, data["Q_rad"], data["Q_conv"]], axis=1).to_numpy()
