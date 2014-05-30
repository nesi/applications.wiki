<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [mpi ([repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/mpi))](#mpi-repository-linkhttpsgithubcomnesiapplicationstreemastercudajobsmpi)
  - [[repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/mpi)](#repository-linkhttpsgithubcomnesiapplicationstreemastercudajobsmpi)
  - [example ([repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/example))](#example-repository-linkhttpsgithubcomnesiapplicationstreemastercudajobsexample)
  - [[repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/example)](#repository-linkhttpsgithubcomnesiapplicationstreemastercudajobsexample)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  n/a
 * **Versions available**:
   * 4.0
   * 5.0
   * 5.5
   * 6.0


There is no documentation for this application provided yet. Please contact eresearch@nesi.org.nz.






### Example SLURM jobs

#### mpi ([repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/mpi))

##### Job description ([download](https://raw.github.com/nesi/applications/master/CUDA/jobs/mpi/job.sl))

```
#!/bin/bash
#SBATCH -J GPU_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --ntasks=4          # number of tasks
#SBATCH --ntasks-per-node=2 # number of tasks per node
#SBATCH --mem-per-cpu=8132  # memory/cpu (in MB)
#SBATCH --cpus-per-task=4   # 4 OpenMP Threads
#SBATCH --gres=gpu:2        # GPUs per node
#SBATCH -C kepler
source /etc/profile
srun binary_cuda_mpi

```

#### [repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/mpi)
#### example ([repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/CUDA/jobs/example/job.sl))

```
#!/bin/bash
# CUDA SubmitScript
##########################################################################
#SBATCH -J CUDA_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --cpus-per-task=2   # 2 OpenMP Threads
#SBATCH --ntasks=1
#SBATCH --gres=gpu:2
##########################################################################
###  Load the Enviroment Modules 
source /etc/profile
module load CUDA/5.5
##########################################################################
###  The files will be allocated in the shared FS ($SCRATCH_DIR)
cd $SCRATCH_DIR
##########################################################################
###  Run the Parallel Program
env | grep SLURM 
srun env

```

#### [repository link](https://github.com/nesi/applications/tree/master/CUDA/jobs/example)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

