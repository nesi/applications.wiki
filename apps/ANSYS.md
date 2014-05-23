<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
  - [Connecting to the build node](#connecting-to-the-build-node)
  - [Running compute jobs](#running-compute-jobs)
- [Example Slurm jobs](#example-slurm-jobs)
  - [Job: fluent ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/fluent))](#job-fluent-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsfluent)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsfluentjobsl)
    - [Input file(s)](#input-files)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: fluent-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/fluent-ll))](#job-fluent-ll-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsfluent-ll)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent-ll/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsfluent-lljobll)
  - [Job: ansys_template ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/ansys_template))](#job-ansys_template-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsansys_template)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/ansys_template/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsansys_templatejobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.ansys.com 
 * **Versions available**:
   * 15.0
   * v145
   * v150
 * **Licensing**: Commercial

ANSYS, Inc. is an engineering simulation software (computer-aided engineering, or CAE) that is headquartered in Canonsburg, Pennsylvania, United States.

ANSYS Fluent software contains the broad physical modeling capabilities needed to model flow, turbulence, heat transfer, and reactions for industrial applications ranging from air flow over an aircraft wing to combustion in a furnace, from bubble columns to oil platforms, from blood flow to semiconductor manufacturing, and from clean room design to wastewater treatment plants. Special models that give the software the ability to model in-cylinder combustion, aeroacoustics, turbomachinery, and multiphase systems have served to broaden its reach. 



### Usage

#### Connecting to the build node

You can use the graphical interfaces of Ansys on the build nodes. Be aware that there are limitations for processes running on the build nodes, e.g., run time is limited. 

First connect to the login node with X forwarding enabled:

    ssh -CY you@login.uoa.nesi.org.nz

Then connect to one of the build nodes:

    ssh -YC build

Load the Abaqus module:

    module load ANSYS

Run e.g.
	
	fluent

or	

	cfx5post

and the GUI will appear. 

#### Running compute jobs

See the example jobs below. You can submit them to the compute nodes by running
	
	sbatch job.sl




### Example Slurm jobs

#### Job: fluent ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/fluent))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent/job.sl))

```
#!/bin/bash
# ANSYS_FLUENT SubmitScript
# Optimized for run parallel job 
######################################################
#SBATCH -J ANSYS_FLUENT_TEST
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=01:03:00     # Walltime
#SBATCH --ntasks=24         # number of tasks
#SBATCH --mem-per-cpu=1024  # memory/cpu (in MB)
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
######################################################
###  Load the Environment
module load ANSYS/15.0

rm FLUENT_HOSTFILE
srun hostname > FLUENT_HOSTFILE
cat FLUENT_HOSTFILE
#########################################################
# the following is a generic command. In order to get this command working
# please decide if you want to run the 2d or 2ddp OR 3d OR 3ddp solver and
# please use ONLY one of the options in the <> shown below
# fluent <2d|2ddp|3d|3ddp> -g -t2

# Between the two EOFluentInput, you can put your fluent script. The example
# reads a case and a data file, initialises the system, does 6000 iterations 
# and writes the results fluent.dat. 
# 'yes' is the answer to 'do you want to overwrite data in fluent.dat'

fluent -v2d -g -t$SLURM_NTASKS -mpi=pcmpi -cnf=FLUENT_HOSTFILE -pib -ssh << EOFluentInput > output.dat
  rc fluent.cas
  rd fluent.dat
  /solve/init/init
  it 6000
  wd fluent.dat
  exit
EOFluentInput

```

##### Input file(s)

 * fluent.cas ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent/files/fluent.cas))
 * fluent.dat ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent/files/fluent.dat))



### Example Load-leveler jobs

#### Job: fluent-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/fluent-ll))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/fluent-ll/job.ll))

```
#@ job_name = FluentJobName
#@ notify_user = a.person@auckland.ac.nz
#@ notification = complete
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = /projects/uoa12345
#@ environment=COPY_ALL
#@ wall_clock_limit = 00:30:00
#@ resources = ConsumableMemory(1048mb) ConsumableVirtualMemory(1048mb)
#@ job_type = parallel
#@ total_tasks=8
#@ output = $(job_name).$(jobid).out
#@ error = $(job_name).$(jobid).err
#@ queue

let "limit = 1048 * 1024"
ulimit -v ${limit} -m ${limit}

# Script to run a Fluent job under Loadleveller
 
# Load the moduel file
module load ANSYS/v150
 
#########################################################
# the following is a generic command. In order to get this command working
# please decide if you want to run the 2d or 2ddp OR 3d OR 3ddp solver and
# please use ONLY one of the options in the <> shown below
# fluent <2d|2ddp|3d|3ddp> -g -t2

# Between the two EOFluentInput, you can put your fluent script. The example
# reads a case and a data file, initialises the system, does 6000 iterations 
# and writes the results fluent.dat. 
# 'yes' is the answer to 'do you want to overwrite data in fluent.dat'

fluent -v2d -g -cnf=$LOADL_HOSTFILE -pinfiniband -ssh << EOFluentInput > output.dat
  rc fluent.cas
  rd fluent.dat
  /solve/init/init
  it 6000
  wd fluent.dat
  exit
EOFluentInput

```
#### Job: ansys_template ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/ansys_template))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/ansys_template/job.ll))

```
#@ shell = /bin/sh
#@ job_name = <myjob>.job
#@ notify_user = <my-email>
#@ notification = complete
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = /projects/uoa12345
#@ wall_clock_limit = 00:30:00
#@ resources = ConsumableMemory(3000mb) ConsumableVirtualMemory(3000mb)
#@ job_type = parallel
#@ total_tasks=40
#@ requirements = (Feature != "rackA")
#@ blocking=unlimited
#@ output = $(job_name).$(jobid).out
#@ error = $(job_name).$(jobid).err
#@ queue

let "limit = 3000 * 1024"
ulimit -v ${limit} -m ${limit}

# Script to run a CFX job under LoadLeveler
ANSYS=/share/apps/ansys/v145

# Make sure we use ssh
CFX5RSH=ssh
MPI_REMSH=ssh
export CFX5RSH
export MPI_REMSH

# Executable and input file.
defname=<input>.def
exe=$ANSYS/CFX/bin/cfx5solve

# Get list of hosts, and count them
ncpu=`cat $LOADL_HOSTFILE|wc -l`
hostlist=`cat $LOADL_HOSTFILE`
hostlist=`echo $hostlist | sed 's/ /,/g' `

ulimit -m 3000*1024 -v 3000*1024

# Run the job
if [ ${ncpu} -lt 2 ] ; then
  $exe -batch -single -def $defname
else
  $exe -batch -single -def $defname -start-method 'HP MPI Distributed Parallel' -partition $ncpu -par-dist $hostlist <-initial-file <my-init-file>>
fi


```


