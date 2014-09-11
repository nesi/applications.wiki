<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example SLURM jobs](#example-slurm-jobs)
  - [test](#test)
  - [H2O](#h2o)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.gaussian.com/ 
 * **Versions available**:
   * C.01
   * D.01
 * **Licensing**: Commercial

Gaussian 09 is the latest version of the Gaussian series of electronic structure programs, used by chemists, chemical engineers, biochemists, physicists and other scientists worldwide. Starting from the fundamental laws of quantum mechanics, Gaussian 09 predicts the energies, molecular structures, vibrational frequencies and molecular properties of molecules and reactions in a wide variety of chemical environments. Gaussian 09's models can be applied to both stable species and compounds which are difficult or impossible to observe experimentally (e.g., short-lived intermediates and transition structures).




### Usage

Recommended usage is to load the Gaussian module into your environment:

    module load Gaussian/D.01

Or, for the older version:

    module load Gaussian/C.01

You should then be able to run g09 from the command line or a LoadLeveler script:

    g09 < gaussian_input.gjf

If you want Gaussian's temporary files (*.inp, *.d2e, *.int, *.rwf and *.scr) to be written to a particular directory, you can achieve this by setting the GAUSS_SCRDIR environment variable in your LoadLeveler script. For example, if you want to put your scratch data on gpfs1m, this should go in your LoadLeveler script before invoking the g09 command:
export GAUSS_SCRDIR=/gpfs1m/<directory>

In its own input file, Gaussian has flags you can set relating to number of processors (%NProcShared) and memory (%Mem). These will ideally be set as follows:

    %NProcShared=<np> (where <np> is the number of cores to be used)
    %Mem=<number><units>. See the Gaussian manual or online help pages for instructions on how to set %Mem. It is good practice to set %Mem to somewhere between 80% and 90% of the memory specification in the node_resources directive of your LoadLeveler file. Setting %Mem this way ensures that, if Gaussian should go marginally out of its own bounds (as I've seen happen from time to time), it won't be killed with extreme prejudice by the queueing system




### Example SLURM jobs

#### test

##### Job description ([download](https://raw.github.com/nesi/applications/master/Gaussian/jobs/test/job.sl))

```
#!/bin/bash
# Gaussian SubmitScript
# Optimized for run parallel job of 8 Cores @ NeSI 
######################################################
#SBATCH -J Gaussian
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=01:00:00     # Walltime
#SBATCH --cpus-per-task=8   # 8 OpenMP Threads
#SBATCH --mem-per-cpu=8132  # memory/cpu (in MB)
######################################################
###  Load the Environment Modules for Gaussian
source /etc/profile.d/modules.sh
module load Gaussian/D.01
######################################################
###  Transferring the data to the local disk  ($SCRATCH_DIR)
cd $SCRATCH_DIR
cp /share/test/Gaussian/test0324.com .
export GAUSS_SCRDIR=$SCRATCH_DIR
######################################################
###  Run the Parallel Program
srun g09 < ./test0324.com > test0324.out
######################################################
###  Transferring the results to the project directory
cp -pr $SCRATCH_DIR $PROJECT/OUT/gaussian/

```

##### [repository link](https://github.com/nesi/applications/tree/master/Gaussian/jobs/test)
#### H2O

##### Job description ([download](https://raw.github.com/nesi/applications/master/Gaussian/jobs/H2O/job.sl))

```
#!/bin/bash

#SBATCH -J H2O
#SBATCH -A uoa99999         # Project Account
#SBATCH -t 01:00:00         # Walltime
#SBATCH --cpus-per-task=8   # 8 OpenMP Threads, same as %NProcShared
#SBATCH --mem-per-cpu=1280  # Memory per CPU (in MB).
                            # Total memory (mem-per-cpu multiplied by
                            # cpus-per-task) should be 2 GB more than
                            # requested with %Mem in Gaussian input.
#SBATCH --workdir=/projects/uoa99999/H2O
#SBATCH -o H2O.out
#SBATCH -e H2O.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=j.bloggs@auckland.ac.nz
#SBATCH --mail-user=jblo123@aucklanduni.ac.nz

module load Gaussian/D.01
export GAUSS_SCRDIR=${SCRATCH_DIR}
srun g09 < water.gjf

```

##### Input file(s)

 * input.gjf ([download](https://raw.github.com/nesi/applications/master/Gaussian/jobs/H2O/files/input.gjf))

##### [repository link](https://github.com/nesi/applications/tree/master/Gaussian/jobs/H2O)


