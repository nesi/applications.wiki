<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example Slurm jobs](#example-slurm-jobs)
  - [Job: example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/example))](#job-example-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsexample)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsexamplejobsl)
    - [Input file(s)](#input-files)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: octave-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/octave-ll))](#job-octave-ll-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsoctave-ll)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/octave-ll/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsoctave-lljobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.gnu.org/software/octave/ 
 * **Version available**: 3.6.4
    

GNU Octave is a high-level interpreted language, primarily intended for numerical computations. It provides capabilities for the numerical solution of linear and nonlinear problems, and for performing other numerical experiments. It also provides extensive graphics capabilities for data visualization and manipulation. Octave is normally used through its interactive command line interface, but it can also be used to write non-interactive programs. The Octave language is quite similar to Matlab so that most programs are easily portable. 



### Usage

module load Octave




### Example Slurm jobs

#### Job: example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/job.sl))

```
#!/bin/bash
#SBATCH -J Serial_Job
#SBATCH --job-name=octave
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=00:10:00     # Walltime
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
#SBATCH --mail-user=myemail@auckland.ac.nz
#SBATCH --mail-type=ALL
module load Octave
octave  'myTest.m'

```

##### Input file(s)

 * myTest.m ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/files/myTest.m))



### Example Load-leveler jobs

#### Job: octave-ll ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/octave-ll))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/octave-ll/job.ll))

```
#! /bin/bash
#@ job_name	      = getting_started
#@ job_type       = serial
#@ initialdir     = $(home)/Octave
#@ input          = /dev/null
#@ output         = $(home)/stdout.txt
#@ error          = $(home)/stderr.txt
#@ wall_clock_limit = 1:00
#@ class          = default
#@ account_no     = uoa12345
#@ initialdir     = /projects/uoa12345
#@ restart        = no
#@ resources      =  ConsumableMemory(2048mb) ConsumableVirtualMemory(2048mb)
#@ group          = nesi
#@ shell          = /bin/bash
#@ notification   = complete
#@ queue
#

module load Octave/3.6.4

let "limit = 2048 * 1024"
ulimit -v ${limit} -m ${limit}
octave  'myTest.m'


```


