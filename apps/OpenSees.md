



### Details

 * **Homepage**:  http://opensees.berkeley.edu 
 * **Version available**: 1.4.8
    

Description: OpenSees is a software framework for developing applications to simulate the performance of structural and geotechnical systems subjected to earthquakes. - Homepage: http://opensees.berkeley.edu







### Example Slurm jobs

#### Job: example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/job.sl))

```
#!/bin/bash
#SBATCH -J example
#SBATCH -A uoa00245         # Project Account
#SBATCH --time=00:20:00     # Walltime
#SBATCH --ntasks=48         # number of tasks
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --workdir=/projects/uoa00245/Cer-Example
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
source /etc/profile
module load OpenSees
srun OpenSeesMP ./example.tcl

```

##### Input file(s)

 * example.tcl ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/files/example.tcl))



