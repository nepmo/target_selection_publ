#!/bin/bash

#SBATCH --partition=cluster                  # Specify the partition (queue) to submit to
#SBATCH --cpus-per-task=8           	     # Number of CPU cores per task
#SBATCH --mem-per-cpu=6000                   # Memory per CPU core (MB)
#SBATCH --time=24:00:00                      # Maximum runtime (hh:mm:ss)
#SBATCH --job-name=create_catalog            # Job name
#SBATCH --output=temp/prep_data.da t         # Standard output log file
#SBATCH --error=temp/prep_data_error.dat     # Standard error log file
#SBATCH --mail-user=user@example.com         # Email for notifications
#SBATCH --mail-type=ALL                      # When to send email (ALL: begin, end, fail)

module purge                            # Clean up loaded modules
module load python/3.11-2023.09         # Load the appropriate Python module

source ../env/project_env/bin/activate 
echo "Starting run at $(date)"             
echo "Running the Python script"

python build_catalog.py

EXIT_CODE=$?
echo "Program finished with exit code $EXIT_CODE at $(date)"  # Show completion status and time


