# Container for the legacy pipeline on an HPC cluster

These are the steps used to run the legacy pipeline (`src/pipeline/`, Python
2.7 with JModelica) on UCL's Myriad cluster. They are kept as a record. The
Dockerfile itself is not in this repository.

1. Write the Dockerfile, in this example `./Dockerfile`.

2. Build the Docker image:

   ```
   docker build -t guokai94/mpcpy:latest -f .\Dockerfile
   ```

3. Log in to Docker Hub:

   ```
   docker login
   ```

4. Push the image:

   ```
   docker push guokai94/mpcpy:latest
   ```

5. On Myriad, pull the image and build an Apptainer sandbox from it:

   ```
   # Load the Apptainer module
   module load apptainer

   # Pull and build a writable docker image
   apptainer build --docker-login -sandbox mpcpy.sif docker://guokai94/mpcpy:latest
   ```

6. Create a writable directory on the host:

   ```
   mkdir -p ~/mpcpy_writable_tmp
   chmod 777 ~/mpcpy_writable_tmp
   ```

7. Run one task inside the container:

   ```
   # Define the path to the container and the Python script
   CONTAINER_PATH=~/mpcpy.sif

   # Define the directory for the GitHub repository
   REPO_DIR=~/mpcpy_writable_tmp/202405_GB_model

   # Get the parameter file corresponding to this task
   PARAM_FILE=$(sed -n "${SGE_TASK_ID}p" $HOME/mpcpy_writable_tmp/202405_GB_model/Code/param_list.txt)

   # Check if PARAM_FILE is set
   if [ -z "$PARAM_FILE" ]; then
       echo "Error: PARAM_FILE is empty. Please check your param_list.txt and ensure it is correctly formatted."
       exit 1
   fi

   # Run the script inside the container with binding to writable temporary directory
   apptainer exec --bind ~/mpcpy_writable_tmp:/tmp $CONTAINER_PATH ~/identification.sh "$PARAM_FILE"
   ```

`scripts/submit_job_standard.sh` submits the tasks as an array job, and each
task runs `scripts/bash.sh` inside this container.
