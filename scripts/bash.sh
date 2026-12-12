#!/bin/bash
#
# In-container runner for the grey-box RC identification pipeline.
# Invoked by submit_job_standard.sh via apptainer exec. Activates the py310
# conda env and dispatches init_GB_simulate.py for this array task.
#
# Environment variables (with defaults matching the guokai94/mpcpy:latest image):
#   CONDA_ACTIVATE — conda activate script path
#                    (default: /home/developer/miniconda3/bin/activate)
#   CONDA_ENV      — orchestrator conda env name (default: py310)
#   MPCPY_ROOT     — in-container repo root
#                    (default: /tmp/202405_GB_model)

PARAM="$1"
NAME="$2"

: "${CONDA_ACTIVATE:=/home/developer/miniconda3/bin/activate}"
: "${CONDA_ENV:=py310}"
: "${MPCPY_ROOT:=/tmp/202405_GB_model}"

echo "Running inside container with config file: $PARAM"
# shellcheck disable=SC1090
source "$CONDA_ACTIVATE" "$CONDA_ENV"
export MPCPY_ROOT
cd "$MPCPY_ROOT/Code" || { echo "Error: cannot cd to $MPCPY_ROOT/Code"; exit 1; }
python init_GB_simulate.py --config "$PARAM" --simulation_name "$NAME"
echo "Execution finished!"
