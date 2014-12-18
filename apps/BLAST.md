<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example SLURM jobs](#example-slurm-jobs)
  - [array](#array)
  - [array_multithreads](#array_multithreads)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.ncbi.nlm.nih.gov/books/NBK1763/ 
 * **Versions available**:
   * 2.2.22
   * 2.2.22-Linux_x86_64
   * 2.2.26
   * 2.2.28
   * 2.2.29-ictce-5.4.0


The Basic Local Alignment Search Tool (BLAST) finds regions of local similarity between sequences. The program compares nucleotide or protein sequences to sequence databases and calculates the statistical significance of matches. BLAST can be used to infer functional and evolutionary relationships between sequences as well as help identify members of gene families.

BLAST+ is a new suite of BLAST tools that utilizes the NCBI C++ Toolkit. The BLAST+ applications have a number of performance and feature improvements over the legacy BLAST applications.



### Usage

Database: /share/db/blast/db/

Databases are located in /share/db/blast/db and will be updated on the 1st of the month. Please ensure there are no jobs accessing the databases at that time. If you need to access the database while it is being updated, you can make a copy of the relevant files in your home directory before the update and reference these instead.






### Example SLURM jobs

#### array

##### Job description ([download](https://raw.github.com/nesi/applications/master/BLAST/jobs/array/job.sl))

```
#!/bin/bash
# NCBI-BLAST+ SubmitScript
# Optimized for run 500 array jobs using single core each.
#################################################################
#SBATCH -J BLAST-SHM
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=08:00:00     # Walltime
#SBATCH --mem-per-cpu=4096  # memory/cpu (in MB)
#SBATCH --cpus-per-task=1   # 1 OpenMP Threads
#SBATCH --array=1-500       # Array definition 
#################################################################
###  Load the Environment
source /etc/profile
module load BLAST
#################################################################
###  The files will be allocated in the /dev/shm FS 
echo $SHM_DIR
mkdir $SHM_DIR/{queries,results}
QUERY=frag_$(printf "%03d\n" $SLURM_ARRAY_TASK_ID)
cp -r /share/test/blast+/NeSI_bench/queries/$QUERY $SHM_DIR/queries/
cd $SHM_DIR
#################################################################
###  Run the Parallel Program
echo $SLURM_ARRAY_TASK_ID
srun blastn -query queries/$QUERY                             \
            -db nt -task blastn -num_alignments 5             \
            -num_descriptions 5 -evalue 0.0001 \
            -out results/$QUERY.out
#################################################################
###  Transferring the results to the project directory
mkdir -p $HOME/OUT/BLAST
cp -pr results/$QUERY.out $HOME/OUT/BLAST/

```

##### [repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array)
#### array_multithreads

##### Job description ([download](https://raw.github.com/nesi/applications/master/BLAST/jobs/array_multithreads/job.sl))

```
#!/bin/bash
# NCBI-BLAST+ SubmitScript
# Optimized for run 1000 array jobs using 4 Threads each.
#################################################################
#SBATCH -J BLAST_SHM_THREADS
#SBATCH -A uoa99999         # Project Account
#SBATCH --time=08:00:00     # Walltime
#SBATCH --mem-per-cpu=4096  # memory/cpu (in MB)
#SBATCH --cpus-per-task=4   # 4 OpenMP Threads
#SBATCH --array=1-1000      # Array definition 
#################################################################
###  Load the Environment
source /etc/profile
module load BLAST
#################################################################
###  The files will be allocated in the /dev/shm FS 
echo $SHM_DIR
mkdir $SHM_DIR/{queries,results}
QUERY=frag_$(printf "%03d\n" $SLURM_ARRAY_TASK_ID)
cp -r /share/test/blast+/jwan547/queries/$QUERY $SHM_DIR/queries/
cd $SHM_DIR
#################################################################
###  Run the Parallel Program
echo $SLURM_ARRAY_TASK_ID
srun blastn -query queries/$QUERY                             \
            -db nt -task blastn -num_alignments 5             \
            -num_threads 3 -num_descriptions 5 -evalue 0.0001 \
            -out results/$QUERY.out
#################################################################
###  Transferring the results to the project directory
mkdir -p $HOME/OUT/BLAST
cp -pr results/$QUERY.out $HOME/OUT/BLAST/

```

##### [repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array_multithreads)


