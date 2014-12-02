<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example SLURM jobs](#example-slurm-jobs)
  - [pmemd.cuda_4096wat_oct](#pmemdcuda_4096wat_oct)
  - [pmemd_4096wat_oct](#pmemd_4096wat_oct)
  - [sander_4096wat_oct](#sander_4096wat_oct)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://ambermd.org 
 * **Version available**: 12-ictce-5.4.0
    

Amber is a molecular simulation package with a wide variety of tools, including programs for model building, energy refinement and molecular dynamics simulations.



### Usage

Load the Amber CUDA module:
    module load Amber/12-ictce-5.4.0




### Example SLURM jobs

#### pmemd.cuda_4096wat_oct

##### Job description ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd.cuda_4096wat_oct/job.sl))

```
#!/bin/bash

#SBATCH -J cuda_4096wat_oct
#SBATCH --time=01:00:00
#SBATCH -A uoa99999
#SBATCH --ntasks=1
#SBATCH --mem-per-cpu=512
#SBATCH --cpus-per-task=1
#SBATCH --gres=gpu:1

module load Amber/12-ictce-5.4.0
touch dummy
srun pmemd.cuda -O < dummy
/bin/rm -f dummy

```

##### Input file(s)

 * inpcrd ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd.cuda_4096wat_oct/files/inpcrd))
 * mdin ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd.cuda_4096wat_oct/files/mdin))
 * prmtop ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd.cuda_4096wat_oct/files/prmtop))

##### [repository link](https://github.com/nesi/applications/tree/master/Amber/jobs/pmemd.cuda_4096wat_oct)
#### pmemd_4096wat_oct

##### Job description ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd_4096wat_oct/job.sl))

```
#!/bin/bash

#SBATCH -J pmemd_4096wat_oct
#SBATCH -A uoa99999
#SBATCH --time=01:00:00
#SBATCH --ntasks=8
#SBATCH --mem-per-cpu=512

module load Amber/12-ictce-5.4.0
srun pmemd.MPI -O

```

##### Input file(s)

 * inpcrd ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd_4096wat_oct/files/inpcrd))
 * mdin ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd_4096wat_oct/files/mdin))
 * prmtop ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/pmemd_4096wat_oct/files/prmtop))

##### [repository link](https://github.com/nesi/applications/tree/master/Amber/jobs/pmemd_4096wat_oct)
#### sander_4096wat_oct

##### Job description ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/sander_4096wat_oct/job.sl))

```
#!/bin/bash

#SBATCH -J sander_4096wat_oct
#SBATCH -A uoa99999
#SBATCH --time=01:00:00
#SBATCH --ntasks=8
#SBATCH --mem-per-cpu=512

module load Amber/12-ictce-5.4.0
srun sander.MPI -O

```

##### Input file(s)

 * inpcrd ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/sander_4096wat_oct/files/inpcrd))
 * mdin ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/sander_4096wat_oct/files/mdin))
 * prmtop ([download](https://raw.github.com/nesi/applications/master/Amber/jobs/sander_4096wat_oct/files/prmtop))

##### [repository link](https://github.com/nesi/applications/tree/master/Amber/jobs/sander_4096wat_oct)


