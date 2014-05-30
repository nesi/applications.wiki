<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example SLURM jobs](#example-slurm-jobs)
  - [array ([repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array))](#array-repository-linkhttpsgithubcomnesiapplicationstreemasterblastjobsarray)
  - [[repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array)](#repository-linkhttpsgithubcomnesiapplicationstreemasterblastjobsarray)
  - [array_multithreads ([repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array_multithreads))](#array_multithreads-repository-linkhttpsgithubcomnesiapplicationstreemasterblastjobsarray_multithreads)
  - [[repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array_multithreads)](#repository-linkhttpsgithubcomnesiapplicationstreemasterblastjobsarray_multithreads)
- [Example LoadLeveler jobs](#example-loadleveler-jobs)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://blast.ncbi.nlm.nih.gov/ 
 * **Versions available**:
   * 2.2.22
   * 2.2.26
   * 2.2.29-ictce-5.4.0


Legacy version. See NCBI-BLAST+ instead.






### Example SLURM jobs

#### array ([repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array))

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
module load NCBI-BLAST+/2.2.29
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

#### [repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array)
#### array_multithreads ([repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array_multithreads))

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
module load NCBI-BLAST+/2.2.29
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

#### [repository link](https://github.com/nesi/applications/tree/master/BLAST/jobs/array_multithreads)

### Example LoadLeveler jobs
LoadLeveler is being replaced by Slurm. For LoadLever job files, please visit the old documentation page: 
https://wiki.auckland.ac.nz/display/CERES/Cluster+Software. 

