#!/bin/bash
#SBATCH --job-name=YOUR_JOB_NAME
#SBATCH --partition=low
#SBATCH --mail-type=BEGIN,END,FAIL # Mail events (NONE, BEGIN, END, FAIL, ALL)
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --time=8:00:00 # Time limit hrs:min:sec
#SBATCH -o %j.out
#SBATCH -e %j.err
#SBATCH --output=abaqus-%j.log

. /etc/bashrc

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

echo "Working Directory = $(pwd)"
echo ""
echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK" 
echo "Running Multi-Threaded Job Using $SLURM_CPUS_ON_NODE CPU Cores"

module purge

module load abaqus
module load intel-oneapi-compilers/2026.1.0
module load GCC/13.2.0      
module list
echo ''Got $SLURM_NTASKS processors.''
unset LANG

abaqus cae noGUI=YOUR_INPUT_FILE
done


