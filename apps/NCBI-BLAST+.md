<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: multi-core ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/multi-core))](#job-multi-core-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsmulti-core)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/multi-core/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsmulti-corejobll)
  - [Job: single ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/single))](#job-single-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobssingle)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/single/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobssinglejobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.ncbi.nlm.nih.gov/books/NBK1763/ 
 * **Versions available**:
   * 2.2.22
   * 2.2.25_ics-2013-sandybridge
   * 2.2.28
   * 2.2.28_ics-2013-sandybridge
   * 2.2.29


The Basic Local Alignment Search Tool (BLAST) finds regions of local similarity between sequences. The program compares nucleotide or protein sequences to sequence databases and calculates the statistical significance of matches. BLAST can be used to infer functional and evolutionary relationships between sequences as well as help identify members of gene families.

BLAST+ is a new suite of BLAST tools that utilizes the NCBI C++ Toolkit. The BLAST+ applications have a number of performance and feature improvements over the legacy BLAST applications.



### Usage

Database: /share/db/blast/db/

Databases are located in /share/db/blast/db and will be updated on the 1st of the month. Please ensure there are no jobs accessing the databases at that time. If you need to access the database while it is being updated, you can make a copy of the relevant files in your home directory before the update and reference these instead.







### Example Load-leveler jobs

#### Job: multi-core ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/multi-core))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/multi-core/job.ll))

```
#@ shell = /bin/bash
#@ job_name = blast+
#@ job_type = serial
#@ parallel_threads = 12
#@ wall_clock_limit = 00:30:00
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = /projects/uoa12345
#@ output = $(job_name).$(jobid).$(stepid).out
#@ error = $(job_name).$(jobid).$(stepid).err
#@ resources = ConsumableMemory(2048mb) ConsumableVirtualMemory(2048mb)
#@ queue
 
# Enforce memory constraints for jobs running on single nodes. Value is in KB
let "limit = 2048 * 1024"
ulimit -v ${limit} -m ${limit}
 
# Load the BLAST module
module load NCBI-BLAST+/2.2.28
 
# Run the query
blastn -query test.fas -db refseq_rna -task blastn -dust no -outfmt 7 -num_threads 12 -out output.txt

```
#### Job: single ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/single))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/single/job.ll))

```
#@ shell = /bin/bash
#@ job_name = blast+
#@ job_type = serial
#@ wall_clock_limit = 00:30:00
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ initialdir = /projects/uoa12345
#@ output = $(job_name).$(jobid).$(stepid).out
#@ error = $(job_name).$(jobid).$(stepid).err
#@ resources = ConsumableMemory(2048mb) ConsumableVirtualMemory(2048mb)
#@ queue
 
# Enforce memory constraints for jobs running on single nodes. Value is in KB
let "limit = 2048 * 1024"
ulimit -v ${limit} -m ${limit}
 
# Load the BLAST module
module load NCBI-BLAST+/2.2.28
 
# Run the query
blastn -query test.fas -db refseq_rna -task blastn -dust no -outfmt 7 -out output.txt

```


