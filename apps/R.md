<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
  - [Plots and graphics](#plots-and-graphics)
  - [Installing libraries](#installing-libraries)
  - [Compiling Libraries](#compiling-libraries)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: test ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/test))](#job-test-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobstest)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/test/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobstestjobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.r-project.org/ 
 * **Versions available**:
   * 2.15.3
   * 2.15.3-sas-support
   * 3.0.1
   * 3.0.2-goolf-1.6.10
   * 3.0.3-goolf-1.5.14
   * 3.0.3-goolf-1.6.10
   * default
 * **Licensing**: free

R is a language and environment for statistical computing and graphics. It is a GNU project which is similar to the S language and environment which was developed at Bell Laboratories (formerly AT&T, now Lucent Technologies) by John Chambers and colleagues. R can be considered as a different implementation of S. There are some important differences, but much code written for S runs unaltered under R.
R provides a wide variety of statistical (linear and nonlinear modelling, classical statistical tests, time-series analysis, classification, clustering, ...) and graphical techniques, and is highly extensible. The S language is often the vehicle of choice for research in statistical methodology, and R provides an Open Source route to participation in that activity.



### Usage

#### Plots and graphics

Plots usually require interactive operations/windows to be commenced. To avoid this and to capture graphical output redirection can be used. Below is an example of redirecting plots to an external png file:

	png(filename="plot.png")  # This line is added to redirect plots below to plot.png file
	par(mfrow=c(2,1))
	plot(dispersed,type="l",ylab="dispersed")
	plot(nondispersed,type="l",ylab="nondispersed")

#### Installing libraries

If you can see the list of available libraries in by typing library() at the R prompt.
	
	R
	...
	> library()

To install more libraries use install.packages("package_name"). It's best to do this from one of the build nodes, for example, to install the sampling library:

	ssh build-gpu-p
	R
	...
	> install.packages("sampling")

You may be asked to select a directory for installing libraries. The default location is recommended.
If you are installing several packages, the first may be ask you to choose a download mirror. New Zealand should be listed.

You can confirm the library has been installed by using the library() command:
	
	> library(package_name)

At the R command prompt when you want to quit R type quit(). You will be asked "Save workspace image? [y/n/c]".  Type n. 
If you have any issues or questions about installing R libraries, please contact us.

#### Compiling Libraries

You can compile custom C libraries for use with R using the R shared library compiler. It is best to do this from one of the build nodes:

	ssh build-gpu-p
	R CMD SHLIB mylib.c

This will create the shared object mylib.so. You can then reference the library in your R script

	dyn.load("~/R/lib64/mylib.so")






### Example Load-leveler jobs

#### Job: test ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/test))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/test/job.ll))

```
#@ shell = /bin/bash
#@ job_name = R_test
#@ class = default
#@ group = nesi
#@ account_no = uoa12345
#@ wall_clock_limit = 00:30:00
#@ resources = ConsumableMemory(4096mb) ConsumableVirtualMemory(4096mb)
#@ job_type = serial
#@ parallel_threads = 1
#@ initialdir = /projects/uoa12345
#@ output = stdout.txt
#@ error = stderr.txt
#@ queue
 
# Enforce memory constraints for jobs running on single nodes. Value is in KB
let "limit = 4096 * 1024"
ulimit -v ${limit} -m ${limit}

R CMD BATCH test.R

```


