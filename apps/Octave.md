



### Details

 * **Homepage**:  http://www.gnu.org/software/octave/ 
 * **Version available**: 3.6.4
    

GNU Octave is a high-level interpreted language, primarily intended for numerical computations. It provides capabilities for the numerical solution of linear and nonlinear problems, and for performing other numerical experiments. It also provides extensive graphics capabilities for data visualization and manipulation. Octave is normally used through its interactive command line interface, but it can also be used to write non-interactive programs. The Octave language is quite similar to Matlab so that most programs are easily portable. 



### Usage

module load Octave




### Example SLURM jobs

#### example

##### Job description ([download](https://raw.github.com/nesi/applications/master/Octave/jobs/example/job.sl))

```
#!/bin/bash
#SBATCH -J Serial_Job
#SBATCH --job-name=octave
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=00:10:00     # Walltime
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH --mail-user=myemail@auckland.ac.nz
#SBATCH --mail-type=ALL
module load Octave
octave  'myTest.m'

```

##### Input file(s)

 * myTest.m ([download](https://raw.github.com/nesi/applications/master/Octave/jobs/example/files/myTest.m))

##### [repository link](https://github.com/nesi/applications/tree/master/Octave/jobs/example)


