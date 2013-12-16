

### Details

 * **Homepage**:  http://www.ansys.com 
 * **Version available**: v145
    

ANSYS, Inc. is an engineering simulation software (computer-aided engineering, or CAE) that is headquartered in Canonsburg, Pennsylvania, United States.



### Usage

To run an Ansys job, have a look at the load-leveler file below.

To post-process your data:

Connect to the login node with X forwarding enabled.

    ssh -YC you@login.uoa.nesi.org.nz

Then connect to one of the build nodes:

    ssh -YC build-gpu-p

Load the Abaqus module

    module load ANSYS/v145

And run your post-processing tool, e.g. cfx-post. 




### Example jobs

#### Job: ansys_template ([repository link](https://github.com/nesi/applications/tree/master/ANSYS/jobs/ansys_template))

##### Job description ([download](https://raw.github.com/nesi/applications/master/ANSYS/jobs/ansys_template/job.ll))

```
#@ shell = /bin/sh
#@ job_name = <myjob>.job
#@ notify_user = <my-email>
#@ notification = complete
#@ class = default
#@ group = nesi
#@ account_no = /nz/nesi
#@ wall_clock_limit = 00:30:00
#@ resources = ConsumableMemory(3000mb) ConsumableVirtualMemory(3000mb)
#@ job_type = parallel
#@ total_tasks=40
#@ requirements = (Feature != "rackA")
#@ blocking=unlimited
#@ initialdir = /home/<mydir>
#@ output = $(job_name).$(jobid).out
#@ error = $(job_name).$(jobid).err
#@ queue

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




