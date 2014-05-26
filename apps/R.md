<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
  - [Plots and graphics](#plots-and-graphics)
  - [Installing libraries](#installing-libraries)
  - [Compiling Libraries](#compiling-libraries)
- [Example Slurm jobs](#example-slurm-jobs)
  - [Job: array ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/array))](#job-array-repository-linkhttpsgithubcomnesiapplicationstreemasterrjobsarray)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/array/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmasterrjobsarrayjobsl)
    - [Input file(s)](#input-files)
  - [Job: test ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/test))](#job-test-repository-linkhttpsgithubcomnesiapplicationstreemasterrjobstest)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/test/job.sl))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmasterrjobstestjobsl)
    - [Input file(s)](#input-files-1)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: test ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/test))](#job-test-repository-linkhttpsgithubcomnesiapplicationstreemasterrjobstest-1)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/test/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmasterrjobstestjobll)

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
If you are installing several packages, you may be asked to choose a download mirror. New Zealand should be listed.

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




### Example Slurm jobs

#### Job: array ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/array))

##### Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/array/job.sl))

```
#!/bin/bash
#SBATCH -J R-array
#SBATCH -A uoa12345         # Project Account
#SBATCH --time=01:00:00     # Walltime (hh:mm:ss)
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
#SBATCH --array=1-10        # Array definition (max 1000 jobs)

# SLURM creates an environment variable that holds the array id (e.g 1 - 10)
# This is useful if you want to read a filename unique to the job e.g input_1.txt, input_2.txt, ... input_10.txt
# It is also useful as a random seed that guarntees each job will draw random numbers in a different sequence.

# You can access this value from within R using Sys.getenv e.g:
# jobid = as.numeric(Sys.getenv("SLURM_ARRAY_TASK_ID"))

# Load the default R environment, for specific versions available see: module spider R
module load R
srun R CMD BATCH array.R

```

##### Input file(s)

 * array.R ([download](https://raw.github.com/nesi/applications/master/R/jobs/array/files/array.R))


#### Job: test ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/test))

##### Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/test/job.sl))

```
#!/bin/bash
#SBATCH -J R-test
#SBATCH -A uoa12345         # Project Account
#SBATCH --time=01:00:00     # Walltime (hh:mm:ss)
#SBATCH --mem-per-cpu=2048  # memory/cpu (in MB)
#SBATCH -C wm               # sb=Sandybridge,wm=Westmere
srun R CMD BATCH test.R

```

##### Input file(s)

 * test.R ([download](https://raw.github.com/nesi/applications/master/R/jobs/test/files/test.R))



### Example Load-leveler jobs

#### Job: test ([repository link](https://github.com/nesi/applications/tree/master/R/jobs/test))

##### Job description ([download](https://raw.github.com/nesi/applications/master/R/jobs/test/job.ll))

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


