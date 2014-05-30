<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [example ([repository link](https://github.com/nesi/applications/tree/master/OpenSees/jobs/example))](#example-repository-linkhttpsgithubcomnesiapplicationstreemasteropenseesjobsexample)
  - [[repository link](https://github.com/nesi/applications/tree/master/OpenSees/jobs/example)](#repository-linkhttpsgithubcomnesiapplicationstreemasteropenseesjobsexample)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://opensees.berkeley.edu/ 
 * **Versions available**:
   * 1.4.8
   * 2.4.3-gmpolf-1.4.8


OpenSees is a software framework for developing applications to simulate the performance of structural and geotechnical systems subjected to earthquakes.

The goal of the OpenSees development is to improve the modeling and computational simulation in earthquake engineering through open-source development. 






### Example SLURM jobs

#### example ([repository link](https://github.com/nesi/applications/tree/master/OpenSees/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/OpenSees/jobs/example/job.sl))

```
#!/bin/bash
#SBATCH -J example
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=00:20:00     # Walltime
#SBATCH --ntasks=48         # number of tasks
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --workdir=/projects/uoa99999
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
source /etc/profile
module load OpenSees
srun OpenSeesMP ./example.tcl

```

##### Input file(s)

 * example.tcl ([download](https://raw.github.com/nesi/applications/master/OpenSees/jobs/example/files/example.tcl))

#### [repository link](https://github.com/nesi/applications/tree/master/OpenSees/jobs/example)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

