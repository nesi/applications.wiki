<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [mpi ([repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/mpi))](#mpi-repository-linkhttpsgithubcomnesiapplicationstreemasternamdjobsmpi)
  - [[repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/mpi)](#repository-linkhttpsgithubcomnesiapplicationstreemasternamdjobsmpi)
  - [cuda ([repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/cuda))](#cuda-repository-linkhttpsgithubcomnesiapplicationstreemasternamdjobscuda)
  - [[repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/cuda)](#repository-linkhttpsgithubcomnesiapplicationstreemasternamdjobscuda)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  n/a
 * **Versions available**:
   * 2.9-cuda
   * 2.9-sandybridge


Scalable molecular dynamics






### Example SLURM jobs

#### mpi ([repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/mpi))

##### Job description ([download](https://raw.github.com/nesi/applications/master/NAMD/jobs/mpi/job.sl))

```
#!/bin/bash
# NAMD MPI SubmitScript
##########################################################################
#SBATCH -J GROMACS_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --ntasks=24         # number of tasks
#SBATCH -C sb               # sb=Sandybridge,wm=Westmere
##########################################################################
###  Load the Enviroment Modules for Gromacs 4.5.4
source /etc/profile
module load NAMD/2.9-sandybridge
##########################################################################
###  The files will be allocated in the shared FS ($SCRATCH_DIR)
cp -pr /share/test/NAMD/apoa1/* $SCRATCH_DIR
cd $SCRATCH_DIR
##########################################################################
###  Run the Parallel Program
export OMP_NUM_THREADS=1
srun namd2 apoa1.namd
##########################################################################
###  Transfering the results to the home directory ($HOME)
cp -pr $SCRATCH_DIR $HOME/OUT/namd

```

#### [repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/mpi)
#### cuda ([repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/cuda))

##### Job description ([download](https://raw.github.com/nesi/applications/master/NAMD/jobs/cuda/job.sl))

```
#!/bin/bash
# NAMD CUDA SubmitScript
##########################################################################
#SBATCH -J GROMACS_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --cpus-per-task=2   # 2 OpenMP Threads
#SBATCH --gres=gpu:2        # GPUs per node
##########################################################################
###  Load the Enviroment Modules for Gromacs 4.5.4
source /etc/profile
module load NAMD/2.9-sandybridge
##########################################################################
###  The files will be allocated in the shared FS ($SCRATCH_DIR)
cp -pr /share/test/NAMD/apoa1/* $SCRATCH_DIR
cd $SCRATCH_DIR
##########################################################################
###  Run the Parallel Program
export OMP_NUM_THREADS=1
srun namd2 apoa1.namd
##########################################################################
###  Transfering the results to the home directory ($HOME)
cp -pr $SCRATCH_DIR $HOME/OUT/namd

```

##### Input file(s)

 * apoa1.namd ([download](https://raw.github.com/nesi/applications/master/NAMD/jobs/cuda/files/apoa1.namd))

#### [repository link](https://github.com/nesi/applications/tree/master/NAMD/jobs/cuda)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

