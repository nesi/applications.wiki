<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example SLURM jobs](#example-slurm-jobs)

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






### Example SLURM jobs
There are no Slurm job files provided yet. Please contact eresearch@nesi.org.nz.


