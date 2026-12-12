#!/bin/bash
#
# Myriad HPC qsub array-job submitter for the grey-box RC identification pipeline.
#
# Environment variables (all have sensible defaults for UCL Myriad):
#   MYRIAD_EMAIL  — email for qsub -m/-M notifications (default: none; disables mail)
#   MPCPY_HOST_ROOT — host-side path of the bind-mount dir holding the repo
#                     (default: $HOME/mpcpy_writable_tmp)
#   MPCPY_REPO_NAME — repo folder name inside MPCPY_HOST_ROOT
#                     (default: 202405_GB_model)
#   SCRATCH_OUTPUT — directory for qsub stdout/stderr logs
#                     (default: $HOME/Scratch/output)
#   CONTAINER_SIF  — path to the Apptainer sandbox
#                     (default: $HOME/mpcpy.sif)
#   BASH_RUNNER    — in-container runner script
#                     (default: $HOME/Scratch/bash.sh)
#
# Usage: ./submit_job_standard.sh <JOB_NAME> <PARAM_LIST_FILE> <HOUR> <NUM_CORES>

# Positional arguments
JOB_NAME=${1:-default}
PARAM_LIST_FILE=${2:-param_list.txt}
HOUR=${3:-3}
NUM_CORES=${4:-15}

# Configurable environment (with defaults)
: "${MPCPY_HOST_ROOT:=$HOME/mpcpy_writable_tmp}"
: "${MPCPY_REPO_NAME:=202405_GB_model}"
: "${SCRATCH_OUTPUT:=$HOME/Scratch/output}"
: "${CONTAINER_SIF:=$HOME/mpcpy.sif}"
: "${BASH_RUNNER:=$HOME/Scratch/bash.sh}"

PARAM_LIST_ABS="${MPCPY_HOST_ROOT}/${MPCPY_REPO_NAME}/Code/params/${PARAM_LIST_FILE}"

# Count logical lines in the param list (works regardless of trailing newline)
if [ ! -f "$PARAM_LIST_ABS" ]; then
    echo "Error: param list not found: $PARAM_LIST_ABS" >&2
    exit 1
fi
NUM_TASKS=$(awk 'END{print NR}' "$PARAM_LIST_ABS")
if [ "$NUM_TASKS" -lt 1 ]; then
    echo "Error: param list is empty: $PARAM_LIST_ABS" >&2
    exit 1
fi

# Optional qsub mail directives (only emitted if MYRIAD_EMAIL is set)
MAIL_DIRECTIVES=""
if [ -n "${MYRIAD_EMAIL:-}" ]; then
    MAIL_DIRECTIVES="#$ -m eas
#$ -M ${MYRIAD_EMAIL}"
fi

TEMP_SCRIPT=$(mktemp /tmp/qsub_script_XXXXXX.sh)

cat <<EOF > "$TEMP_SCRIPT"
#!/bin/bash -l

${MAIL_DIRECTIVES}

# Request time
#$ -l h_rt=${HOUR}:0:0

# Request memory
#$ -l mem=5G

# Request TMPDIR space
#$ -l tmpfs=25G

# Job name
#$ -N ${JOB_NAME}

# Cores per task
#$ -pe smp ${NUM_CORES}

# Working directory and log destinations
#$ -wd ${SCRATCH_OUTPUT}
#$ -o ${SCRATCH_OUTPUT}/output_\$TASK_ID.txt
#$ -e ${SCRATCH_OUTPUT}/error_\$TASK_ID.txt

# Array job size
#$ -t 1-${NUM_TASKS}

module load apptainer

CONTAINER_PATH=${CONTAINER_SIF}
REPO_DIR=${MPCPY_HOST_ROOT}/${MPCPY_REPO_NAME}

PARAM_FILE=\$(sed -n "\${SGE_TASK_ID}p" ${PARAM_LIST_ABS})

if [ -z "\$PARAM_FILE" ]; then
    echo "Error: PARAM_FILE is empty (task \${SGE_TASK_ID}). Check param_list.txt formatting."
    exit 1
fi

/usr/bin/time --verbose apptainer exec --bind ${MPCPY_HOST_ROOT}:/tmp \$CONTAINER_PATH ${BASH_RUNNER} "\$PARAM_FILE" "${JOB_NAME}"
EOF

qsub "$TEMP_SCRIPT"
rm "$TEMP_SCRIPT"

echo "Job submitted with the following parameters:"
echo "  HOUR:            $HOUR"
echo "  Number of cores: $NUM_CORES"
echo "  Job name:        $JOB_NAME"
echo "  Param list file: $PARAM_LIST_FILE"
echo "  Number of tasks: $NUM_TASKS (counted from $PARAM_LIST_ABS)"
echo "  Host root:       $MPCPY_HOST_ROOT"
echo "  Container:       $CONTAINER_SIF"
