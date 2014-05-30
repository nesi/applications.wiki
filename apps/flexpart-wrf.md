<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [example ([repository link](https://github.com/nesi/applications/tree/master/flexpart-wrf/jobs/example))](#example-repository-linkhttpsgithubcomnesiapplicationstreemasterflexpart-wrfjobsexample)
  - [[repository link](https://github.com/nesi/applications/tree/master/flexpart-wrf/jobs/example)](#repository-linkhttpsgithubcomnesiapplicationstreemasterflexpart-wrfjobsexample)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  n/a
 * **Versions available**:
   * 2006-sandybridge
   * 2006-westmere


A Lagrangian Particle Dispersion Model






### Example SLURM jobs

#### example ([repository link](https://github.com/nesi/applications/tree/master/flexpart-wrf/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/flexpart-wrf/jobs/example/job.sl))

```
#!/bin/bash
# FLEXPART-WRF SubmitScript
# Optimized for run on NeSI Pan Cluster
######################################################
#SBATCH -J FLEXPART-WRF
#SBATCH -A nesi99999           # Project Account
#SBATCH --time=00:10:00        # Walltime
#SBATCH --mem-per-cpu=1024     # memory/cpu (in MB)
######################################################
###  Load the Environment
source /etc/profile.d/modules.sh
module load flexpart-wrf/2006-westmere
######################################################
###  The files will be allocated in the shared FS 
cd /share/src/flexpart-wrf/run.example2
######################################################
###  Run the Parallel Program
srun flexpart_wrf

```

#### [repository link](https://github.com/nesi/applications/tree/master/flexpart-wrf/jobs/example)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

