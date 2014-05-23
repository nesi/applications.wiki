<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: java_sleep ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/java_sleep))](#job-java_sleep-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsjava_sleep)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/java_sleep/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsjava_sleepjobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://openjdk.java.net/ 
 * **Versions available**:
   * 1.7.0_25
   * 1.7.0_51
   * 1.8.0_5


Java is a computer programming language that is concurrent, class-based, object-oriented, and specifically designed to have as few implementation dependencies as possible. It is intended to let application developers "write once, run anywhere" (WORA), meaning that code that runs on one platform does not need to be recompiled to run on another. Java applications are typically compiled to bytecode (class file) that can run on any Java virtual machine (JVM) regardless of computer architecture. Java is, as of 2012, one of the most popular programming languages in use, particularly for client-server web applications, with a reported 9 million developers.[10][11] Java was originally developed by James Gosling at Sun Microsystems (which has since merged into Oracle Corporation) and released in 1995 as a core component of Sun Microsystems' Java platform. The language derives much of its syntax from C and C++, but it has fewer low-level facilities than either of them.







### Example Load-leveler jobs

#### Job: java_sleep ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/java_sleep))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/java_sleep/job.ll))

```
##########################################################################################
# A job to execute a java jar file which prints out a string every xx seconds,
# sleeping inbetween, yy times.
##########################################################################################

#@ job_type       = serial
#@ initialdir     = //gpfs1m/projects/uoa99999/markus.binsteiner/active-jobs/java_sleep_2013.11.18_16.26.58.457/
#@ input          = /dev/null
#@ output         = //gpfs1m/projects/uoa99999/markus.binsteiner/active-jobs/java_sleep_2013.11.18_16.26.58.457/stdout.txt
#@ error          = //gpfs1m/projects/uoa99999/markus.binsteiner/active-jobs/java_sleep_2013.11.18_16.26.58.457/stderr.txt
#@ wall_clock_limit = 70:00
#@ class          = pan
#@ restart        = no
#@ resources   =  ConsumableMemory(8096) ConsumableVirtualMemory(8096)
#@ group   = nesi
#@ account_no = uoa12345
#@ initialdir = /projects/uoa12345
#@ shell = /bin/bash
#@ queue


ulimit -v 13533184 -m 8290304
/share/apps/smpexec  -s  java  '-XX:MaxHeapSize=64m' '-Xmx128m' '-cp' 'JavaSleep.jar' 'nz.org.nesi.javaTestJob.JavaTestJob' '360' '10'


```


