<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example Slurm jobs](#example-slurm-jobs)
  - [Job: mpi ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/mpi))](#job-mpi-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsmpi)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/mpi/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsmpijobsl)
  - [Job: openmp ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/openmp))](#job-openmp-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsopenmp)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/openmp/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsopenmpjobsl)
  - [Job: cuda-mpi ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/cuda-mpi))](#job-cuda-mpi-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobscuda-mpi)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/cuda-mpi/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobscuda-mpijobsl)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.gromacs.org/ 
 * **Version available**: 4.5.7-sandybridge
    

GROMACS is a versatile package to perform molecular dynamics, i.e. simulate the Newtonian equations of motion for systems with hundreds to millions of particles. It is primarily designed for biochemical molecules like proteins, lipids and nucleic acids that have a lot of complicated bonded interactions, but since GROMACS is extremely fast at calculating the nonbonded interactions (that usually dominate simulations) many groups are also using it for research on non-biological systems, e.g. polymers.






### Example Slurm jobs

#### Job: mpi ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/mpi))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/mpi/job.sl))

```
#!/bin/bash
# Gromacs MPI SubmitScript
##########################################################################
#SBATCH -J GROMACS_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --ntasks=24         # number of tasks
##########################################################################
###  Load the Enviroment Modules for Gromacs 4.5.4
source /etc/profile
module load gromacs/4.5.4
##########################################################################
###  Transfering the data to the local disk  ($SCRATCH_DIR)
cd $SCRATCH_DIR
cp $HOME/Gromacs_9LDT/input/* .
##########################################################################
###  Run the Parallel Program
srun grompp -f full_vdw.mdp -c 9LDT-pt-md-3.gro -p 9LDT-bu.top -o 9LDT-bu.tpr
srun mdrun_mpi -v -s 9LDT-bu.tpr -o 9LDT-bu.trr > mdrun.out
##########################################################################
###  Transfering the results to the home directory ($HOME)
cp -pr $SCRATCH_DIR $HOME/results/

```


#### Job: openmp ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/openmp))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/openmp/job.sl))

```
#!/bin/bash
# Gromacs OpenMP SubmitScript
##########################################################################
#SBATCH -J GROMACS_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --cpus-per-task=12  # 4 OpenMP Threads
##########################################################################
###  Load the Enviroment Modules for Gromacs 4.5.4
source /etc/profile
module load gromacs/4.5.4
##########################################################################
###  Transfering the data to the local disk  ($SCRATCH_DIR)
cd $SCRATCH_DIR
cp $HOME/Gromacs_9LDT/input/* .
##########################################################################
###  Run the Parallel Program
srun grompp -f full_vdw.mdp -c 9LDT-pt-md-3.gro -p 9LDT-bu.top -o 9LDT-bu.tpr
srun mdrun_mpi -v -s 9LDT-bu.tpr -o 9LDT-bu.trr > mdrun.out
##########################################################################
###  Transfering the results to the home directory ($HOME)
cp -pr $SCRATCH_DIR $HOME/results/

```


#### Job: cuda-mpi ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/cuda-mpi))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/cuda-mpi/job.sl))

```
#!/bin/bash
# Gromacs MPI+OpenMP+CUDA SubmitScript
##########################################################################
#SBATCH -J GROMACS_JOB
#SBATCH --time=01:00:00     # Walltime
#SBATCH -A uoa99999         # Project Account
#SBATCH --mem-per-cpu=8132  # memory/cpu (in MB)
#SBATCH --ntasks=4          # number of tasks
#SBATCH --ntasks-per-node=2 # number of tasks per node
#SBATCH --cpus-per-task=4   # 4 OpenMP Threads
#SBATCH --gres=gpu:2        # GPUs per node
#SBATCH -C kepler
##########################################################################
###  Load the Enviroment Modules for Gromacs 4.5.4
source /etc/profile
module load gromacs/4.5.4
##########################################################################
###  Transfering the data to the local disk  ($SCRATCH_DIR)
cd $SCRATCH_DIR
cp $HOME/Gromacs_9LDT/input/* .
##########################################################################
###  Run the Parallel Program
srun grompp -f full_vdw.mdp -c 9LDT-pt-md-3.gro -p 9LDT-bu.top -o 9LDT-bu.tpr
srun mdrun_mpi -v -s 9LDT-bu.tpr -o 9LDT-bu.trr > mdrun.out
##########################################################################
###  Transfering the results to the home directory ($HOME)
cp -pr $SCRATCH_DIR $HOME/results/

```





