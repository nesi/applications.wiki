<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example Slurm jobs](#example-slurm-jobs)
  - [Job: abaqus_example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example))](#job-abaqus_example-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsabaqus_example)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsabaqus_examplejobsl)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: abaqus_example-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example-ll))](#job-abaqus_example-ll-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsabaqus_example-ll)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example-ll/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsabaqus_example-lljobll)
  - [Job: abaqus_example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example))](#job-abaqus_example-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsabaqus_example-1)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsabaqus_examplejobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.3ds.com/products-services/simulia/portfolio/abaqus 
 * **Versions available**:
   * 6.10-EF1
   * 6.13
   * 6.13.2-linux-x86_64
 * **Licensing**: Commercial

Abaqus FEA (formerly ABAQUS) is a suite of software applications for finite element analysis and computer-aided engineering,
originally released in 1978. The Abaqus product suite consists of five core software products:

    * Abaqus/CAE, or "Complete Abaqus Environment" (a recursive acronym and backronym with an obvious root in Computer-Aided Engineering). It is a software application used for both the modeling and analysis of mechanical components and assemblies (pre-processing) and visualizing the finite element analysis result. A subset of Abaqus/CAE including only the post-processing module can be launched independently in the Abaqus/Viewer product.
    * Abaqus/Standard, a general-purpose Finite-Element analyzer that employs implicit integration scheme (traditional).
    * Abaqus/Explicit, a special-purpose Finite-Element analyzer that employs explicit integration scheme to solve highly nonlinear systems with many complex contacts under transient loads.
    * Abaqus/CFD, a Computational Fluid Dynamics software application which provides advanced computational fluid dynamics capabilities with extensive support for preprocessing and postprocessing provided in Abaqus/CAE.
    * Abaqus/Electromagnetic, a Computational electromagnetics software application which solves advanced computational electromagnetic problems.

The Abaqus products use the open-source scripting language Python for scripting and customization.
Abaqus/CAE uses the fox-toolkit for GUI development.



### Usage


You can run CAE in interactive mode on one of our build nodes. This is only for design purposes.

NOTE: If you want to test your model you must submit it as a job.


Connect to the login node with X forwarding enabled.

    ssh -Y you@login.uoa.nesi.org.nz

Then connect to one of the build nodes:

    ssh -Y build-gpu-p

Load the Abaqus module

    module load Abaqus

Start Abaqus CAE

    abaqus cae

NOTE: This doesn't seem to work with Mac OS X




### Example Slurm jobs

#### Job: abaqus_example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example/job.sl))

```
#!/bin/bash
# Abaqus SubmitScript
# Optimized for run parallel job 
######################################################
#SBATCH -J Abaqus_TEST
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=08:00:00     # Walltime
#SBATCH --ntasks=24         # number of tasks
#SBATCH --mem-per-cpu=1024  # memory/cpu (in MB)
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
######################################################
###  Load the Environment
source /etc/profile
module load Abaqus
######################################################
###  The files will be allocated in the shared FS
cp myinput.inp $SCRATCH_DIR
cd $SCRATCH_DIR
source /share/SubmitScripts/slurm/slurm_setup_abaqus-env.sh
######################################################
###  Run the Parallel Program
abaqus job=test input=myinput.inp cpus=$SLURM_NTASKS -verbose 3 standard_parallel=all scratch=$SCRATCH_DIR mp_mode=mpi interactive
######################################################
###  Transferring the results to the home directory ($HOME)
mkdir -p $HOME/OUT/abaqus
cp -pr $SCRATCH_DIR $HOME/OUT/abaqus

```



### Example Load-leveler jobs

#### Job: abaqus_example-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example-ll))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example-ll/job.ll))

```
##########################################################################################
# for detailed information about LoadLeveler job description files, please visit:
#    - https://wiki.auckland.ac.nz/display/CERES/NeSI+Pan+Cluster+Job+Submission+Guide
#    - https://wiki.auckland.ac.nz/display/CERES/LoadLeveler+-+job+submission
#    - https://wiki.auckland.ac.nz/display/CERES/LoadLeveler+-+example+scripts
##########################################################################################

#@ shell = /bin/bash
#@ job_name = test
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = $(HOME)
#@ wall_clock_limit = 1:00:00
#@ resources = ConsumableMemory(10gb) ConsumableVirtualMemory(10gb)
#@ job_type = parallel
#@ total_tasks = 10
#@ output = stdout.txt
#@ error = stderr.txt
#@ queue

# Enforce memory constraints on master process. Value is in KB
let "limit = 10 * 1024  *1024"
ulimit -v ${limit} -m ${limit}

# Prepare the Abaqus env file
envFile=abaqus_v6.env
echo "import os">>$envFile
mp_host_list="["

# Set the hostlist in a format appropriate for Abaqus
for i in $(cat $LOADL_HOSTFILE) ; do
    mp_host_list="${mp_host_list}['$i', 1],"
done

mp_host_list=`echo ${mp_host_list} | sed -e "s/,$//"`
mp_host_list="${mp_host_list}]"
export mp_host_list
echo "mp_host_list=${mp_host_list}" >>abaqus_v6.env
echo "mp_mpirun_path = {HP:'/share/apps/aba/6.10-EF1/External/mpi/hpmpi-2.3/bin/mpirun'}" >> abaqus_v6.env
echo "mp_rsh_command = 'ssh -x -n -l %U %H %C'" >> abaqus_v6.env

/share/apps/aba/6.10-EF1/exec/abq610ef1.exe job=test input=myinput.inp cpus=10 standard_parallel=all mp_mode=mpi interactive

```
#### Job: abaqus_example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/abaqus_example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/abaqus_example/job.ll))

```
##########################################################################################
# for detailed information about LoadLeveler job description files, please visit:
#    - https://wiki.auckland.ac.nz/display/CERES/NeSI+Pan+Cluster+Job+Submission+Guide
#    - https://wiki.auckland.ac.nz/display/CERES/LoadLeveler+-+job+submission
#    - https://wiki.auckland.ac.nz/display/CERES/LoadLeveler+-+example+scripts
##########################################################################################

#@ shell = /bin/bash
#@ job_name = test
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = $(HOME)
#@ wall_clock_limit = 1:00:00
#@ resources = ConsumableMemory(10gb) ConsumableVirtualMemory(10gb)
#@ job_type = parallel
#@ total_tasks = 10
#@ output = stdout.txt
#@ error = stderr.txt
#@ queue

# Enforce memory constraints on master process. Value is in KB
let "limit = 10 * 1024  *1024"
ulimit -v ${limit} -m ${limit}

# Prepare the Abaqus env file
envFile=abaqus_v6.env
echo "import os">>$envFile
mp_host_list="["

# Set the hostlist in a format appropriate for Abaqus
for i in $(cat $LOADL_HOSTFILE) ; do
    mp_host_list="${mp_host_list}['$i', 1],"
done

mp_host_list=`echo ${mp_host_list} | sed -e "s/,$//"`
mp_host_list="${mp_host_list}]"
export mp_host_list
echo "mp_host_list=${mp_host_list}" >>abaqus_v6.env
echo "mp_mpirun_path = {HP:'/share/apps/aba/6.10-EF1/External/mpi/hpmpi-2.3/bin/mpirun'}" >> abaqus_v6.env
echo "mp_rsh_command = 'ssh -x -n -l %U %H %C'" >> abaqus_v6.env

/share/apps/aba/6.10-EF1/exec/abq610ef1.exe job=test input=myinput.inp cpus=10 standard_parallel=all mp_mode=mpi interactive

```


