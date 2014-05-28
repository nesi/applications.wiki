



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



### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever jobs files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

