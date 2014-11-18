<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example SLURM jobs](#example-slurm-jobs)
  - [list_commands](#list_commands)
  - [regression_wizard](#regression_wizard)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  "http://www.phenix-online.org/" 
 * **Version available**: 1.9-1692
    

PHENIX is a software suite for the automated determination of molecular structures using X-ray crystallography and other methods.



### Usage

Please note that Phenix integration with Rosetta only works with non-mpi Rosetta.




### Example SLURM jobs

#### list_commands

##### Job description ([download](https://raw.github.com/nesi/applications/master/phenix/jobs/list_commands/job.sl))

```
#!/bin/bash
#SBATCH -J phenix_commands
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=05:00:00     # Walltime
#SBATCH --mem-per-cpu=8132  # memory/cpu (in MB)

module load phenix/1.9-1692
source phenix_env.sh

srun phenix.commands

```

##### [repository link](https://github.com/nesi/applications/tree/master/phenix/jobs/list_commands)
#### regression_wizard

##### Job description ([download](https://raw.github.com/nesi/applications/master/phenix/jobs/regression_wizard/job.sl))

```
#!/bin/bash
#SBATCH -J phenix_commands
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=05:00:00     # Walltime
#SBATCH --mem-per-cpu=8132  # memory/cpu (in MB)

module load Rosetta/3.5-gcc-4.4.6
module load phenix/1.9-1692
export PHENIX_ROSETTA_PATH=$MODULE_ROSETTA_ROOT
source phenix_env.sh

srun phenix_regression.wizards.test_command_line_rosetta_quick

```

##### [repository link](https://github.com/nesi/applications/tree/master/phenix/jobs/regression_wizard)


