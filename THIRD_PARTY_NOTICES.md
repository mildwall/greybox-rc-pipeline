# Third-party notices

The code in this repository is released under the MIT licence (see
[`LICENSE`](LICENSE)). Two Modelica classes in it are copied from other
libraries, the reference data were made with other people's software, the
files under `results/paper_ucl_rdr/` and `results/paper_derived/` are under
CC BY 4.0, and the pipelines use software that is not included here. This
file lists them.

## 1. Code copied into this repository

Both classes are in `models/RC_BESTEST_int.mo`, which declares
`uses(Modelica(version="3.2.3"), Buildings(version="8.1.0"))`.

### `RC_BESTEST.BaseClass.RadCoeff`

A scalar version of `Buildings.ThermalZones.Detailed.BaseClasses.SkyRadiationExchange`
from the Modelica Buildings Library, version 8.0.0
(<https://github.com/lbl-srg/modelica-buildings>). The licence text below is
the same in versions 8.0.0 and 8.1.0.

```
Modelica Buildings Library. Copyright (c) 1998-2020 Modelica Association,
International Building Performance Simulation Association (IBPSA),
The Regents of the University of California, through Lawrence Berkeley
National Laboratory (subject to receipt of any required approvals from the
U.S. Dept. of Energy) and contributors. All rights reserved.

NOTICE. This Software was developed under funding from the U.S. Department
of Energy and the U.S. Government consequently retains certain rights. As
such, the U.S. Government has been granted for itself and others acting on
its behalf a paid-up, nonexclusive, irrevocable, worldwide license in the
Software to reproduce, distribute copies to the public, prepare derivative
works, and perform publicly and display publicly, and to permit other to do
so.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice,
   this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

3. Neither the names of the Modelica Association, International Building
   Performance Simulation Association (IBPSA), the University of California,
   Lawrence Berkeley National Laboratory, U.S. Dept. of Energy, nor the names
   of its contributors may be used to endorse or promote products derived
   from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
POSSIBILITY OF SUCH DAMAGE.

You are under no obligation whatsoever to provide any bug fixes, patches,
or upgrades to the features, functionality or performance of the source
code ("Enhancements") to anyone; however, if you choose to make your
Enhancements available either publicly, or directly to Lawrence Berkeley
National Laboratory, without imposing a separate written license agreement
for such Enhancements, then you hereby grant the following license: a
non-exclusive, royalty-free perpetual license to install, use, modify,
prepare derivative works, incorporate into other computer software,
distribute, and sublicense such enhancements or derivative works thereof,
in binary and source code form.
```

### `RC_BESTEST.BaseClass.ThermalResistor`

A modified copy of `Modelica.Thermal.HeatTransfer.Components.ThermalResistor`
from the Modelica Standard Library, version 3.2.3
(<https://github.com/modelica/ModelicaStandardLibrary>). The modification
adds a second resistance `R1` and an input `u` that blends between `R` and
`R1`. Version 3.2.3 is released under the BSD 3-clause licence.

```
BSD 3-Clause License

Copyright (c) 1998-2019, Modelica Association and contributors
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice,
   this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its
   contributors may be used to endorse or promote products derived from
   this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
POSSIBILITY OF SUCH DAMAGE.
```

The other classes in `models/RC_BESTEST_int.mo` are the repository's own.
They refer to classes of the Modelica Buildings Library and the Modelica
Standard Library by name; those libraries are not included here.

## 2. Data in this repository

| Files | Source | Licence |
|---|---|---|
| `data/measurement/`, `data/internal/` | Simulation output of the BOPTEST test case `bestest_air` (BESTEST Case 900 with an idealized fan coil unit), BOPTEST v0.6.0, <https://github.com/ibpsa/project1-boptest> | The BOPTEST licence (BSD 3-clause with the same added paragraph as above, copyright IBPSA and contributors) covers the software. The data are output produced for this work. |
| `data/weather/DRYCOLD.epw` | Typical meteorological year for Denver-Stapleton, Colorado (WBAN 23062, WMO 724690, records dated 1959), in EnergyPlus weather format. It came with the Modelica Buildings Library, which ships this weather as `DRYCOLD`; it is also the Denver weather of ASHRAE Standard 140 and of BOPTEST. | Distributed with the Modelica Buildings Library under the licence in section 1. |
| BESTEST Case 900 | The test building of ANSI/ASHRAE Standard 140. No text or table of the standard is copied here. | The standard is ASHRAE copyright. |
| `results/paper_ucl_rdr/` | Ten files of the paper's data deposit, copied without change under their own names: Chen, G., Korolija, I., & Rovas, D. (2026). Data for "Evaluating single-zone grey-box thermal models: Impact of model structure on prediction accuracy and computational cost". University College London. Dataset, version 1. <https://doi.org/10.5522/04/30082495>. `MANIFEST.md` there lists the files and what was left out. | Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/>. Provided as is, without warranties, as the licence states. |
| `results/paper_derived/test_week_sums.csv` | Not part of the deposit. Derived for this repository by `scripts/paper_test_week_sums.py` from the processed per-run tables of the same paper's runs (Chen, Korolija and Rovas, 2026), which are not public: per-run solver time and sums of the test-week zone-air temperatures. `MANIFEST.md` there describes every column. | CC BY 4.0, as the deposit. Cite the paper and the deposit when you use it. |

## 3. Software used but not included

| Software | Used by | Licence | Source |
|---|---|---|---|
| MPCPy | Legacy pipeline | BSD 3-clause with an added paragraph, copyright The Regents of the University of California, through Lawrence Berkeley National Laboratory | <https://github.com/lbl-srg/MPCPy> |
| Modified MPCPy (adds `global_start` and `scale`) | Legacy pipeline | A fork of MPCPy under the same licence | <https://github.com/mildwall/MPCPy>, branch `Improvement` |
| pyDOE (Latin hypercube samples, called by the modified MPCPy) | Legacy pipeline | BSD | <https://pypi.org/project/pyDOE/> |
| JModelica.org, revision 14023 | Legacy pipeline | GPL v3. Its open-source distribution was discontinued in December 2019. | <https://jmodelica.org> |
| IPOPT 3.12.4 | Legacy pipeline | Eclipse Public License 1.0 | <https://github.com/coin-or/Ipopt> |
| HSL MA57 and MA27 | Legacy pipeline (MA57 for parameter estimation, MA27 for state estimation) | HSL Academic Licence (MA57) and HSL Archive licence (MA27). Neither may be redistributed; each user must obtain them from HSL. Not needed by the open runtime. | <https://www.hsl.rl.ac.uk> |
| Modelica Buildings Library 8 and Modelica Standard Library 3.2.3 | Legacy pipeline (classes referred to by name) | As in section 1 | See section 1 |
| CasADi 3.8 | Open runtime | LGPL v3 or later | <https://github.com/casadi/casadi> |
| IPOPT 3.14, as shipped with CasADi | Open runtime | Eclipse Public License 2.0 | <https://github.com/coin-or/Ipopt> |
| MUMPS 5.8, as shipped with CasADi | Open runtime | CeCILL-C | <https://mumps-solver.org> |
| NumPy, SciPy, pandas, Matplotlib, seaborn, scikit-learn, PyYAML, pytz, Jupyter | Open runtime and notebooks (scikit-learn: notebook 05, Fig. 8) | Each under its own licence, installed from PyPI (`environment/requirements.txt`) | PyPI |

## 4. Sources to cite

- ASHRAE. ANSI/ASHRAE Standard 140-2023, *Method of Test for Evaluating
  Building Performance Simulation Software*. Atlanta: ASHRAE, 2023.
- Blum, D., Arroyo, J., Huang, S., Drgoňa, J., Jorissen, F., Walnum, H. T.,
  Chen, Y., Benne, K., Vrabie, D., Wetter, M., & Helsen, L. (2021). Building
  optimization testing framework (BOPTEST) for simulation-based benchmarking
  of control strategies in buildings. *Journal of Building Performance
  Simulation*, 14(5), 586-610. https://doi.org/10.1080/19401493.2021.1986574
- Blum, D. H., & Wetter, M. (2017). MPCPy: An open-source software platform
  for model predictive control in buildings. *Proceedings of the 15th
  Conference of the International Building Performance Simulation
  Association*, San Francisco, CA.
- Wetter, M., Zuo, W., Nouidui, T. S., & Pang, X. (2014). Modelica Buildings
  library. *Journal of Building Performance Simulation*, 7(4), 253-270.
  https://doi.org/10.1080/19401493.2013.765506
- Magnusson, F., & Åkesson, J. (2015). Dynamic optimization in JModelica.org.
  *Processes*, 3(2), 471-496. https://doi.org/10.3390/pr3020471
- Wächter, A., & Biegler, L. T. (2006). On the implementation of an
  interior-point filter line-search algorithm for large-scale nonlinear
  programming. *Mathematical Programming*, 106(1), 25-57.
  https://doi.org/10.1007/s10107-004-0559-y
- HSL. A collection of Fortran codes for large scale scientific computation.
  https://www.hsl.rl.ac.uk
- Andersson, J. A. E., Gillis, J., Horn, G., Rawlings, J. B., & Diehl, M.
  (2019). CasADi: a software framework for nonlinear optimization and
  optimal control. *Mathematical Programming Computation*, 11, 1-36.
  https://doi.org/10.1007/s12532-018-0139-4
- Amestoy, P. R., Duff, I. S., L'Excellent, J.-Y., & Koster, J. (2001). A
  fully asynchronous multifrontal solver using distributed dynamic
  scheduling. *SIAM Journal on Matrix Analysis and Applications*, 23(1),
  15-41. https://doi.org/10.1137/S0895479899358194
