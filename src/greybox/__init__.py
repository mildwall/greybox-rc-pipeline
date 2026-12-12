"""Grey-box RC models of a single thermal zone, in plain Python 3.

An open re-implementation of the models in models/RC_BESTEST_int.mo, used to
compare model structures without JModelica. See the README for what it does
and does not reproduce.
"""

from .structures import Config, all_configs
from .network import AREAS, INPUTS, build, state_names
from .simulate import simulate
