<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [hybrid ([repository link](https://github.com/nesi/applications/tree/master/lammps/jobs/hybrid))](#hybrid-repository-linkhttpsgithubcomnesiapplicationstreemasterlammpsjobshybrid)
  - [[repository link](https://github.com/nesi/applications/tree/master/lammps/jobs/hybrid)](#repository-linkhttpsgithubcomnesiapplicationstreemasterlammpsjobshybrid)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  n/a
 * **Versions available**:
   * 12Aug13-sandybridge
   * 24Apr13-sandybridge


LAMMPS (version 24Apr13) compiled with Intel Cluster Studio XE 2013






### Example SLURM jobs

#### hybrid ([repository link](https://github.com/nesi/applications/tree/master/lammps/jobs/hybrid))

##### Job description ([download](https://raw.github.com/nesi/applications/master/lammps/jobs/hybrid/job.sl))

```
#!/bin/bash
# LAMMPS SubmitScript
# Optimized for run parallel job of 1024 Cores at NeSI 
######################################################
#SBATCH -J LAMMPS
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=00:30:00     # Walltime
#SBATCH --mem-per-cpu=4096  # memory/cpu (in MB)
#SBATCH --ntasks=128        # Number of tasks
#SBATCH --cpus-per-task=8   # Number of OpenMP threads
######################################################
###  Load the Environment
source /etc/profile.d/modules.sh
module load lammps/12Aug13-sandybridge
######################################################
###  The files will be allocated in the shared FS 
cd $SCRATCH_DIR
cp -pr /share/test/LAMMPS/* .
######################################################
###  Run the Parallel Program
#Lennard Jones Benchmark input parameters: Weak Scaling
srun lmp_mpi -var x 10 -var y 40 -var z 40 -in in.lj
######################################################
###  Transferring the results to the home directory
cp -pr $SCRATCH_DIR $HOME/OUT/lammps/

```

#### [repository link](https://github.com/nesi/applications/tree/master/lammps/jobs/hybrid)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

