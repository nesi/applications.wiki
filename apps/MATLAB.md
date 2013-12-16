

### Details

 * **Homepage**:  http://www.mathworks.com.au/products/matlab/ 
 * **Versions available**:
   * UoA-FoE
   * UoA-FoE-R2012b
   * UoA-FoS
   * UoA-FoS-R2012a
   * UoA-FoS-R2012a-prev
   * UoA-FoS-R2012a-test
 * **Licensing**: Commercial

MATLAB is a high-level technical computing language and interactive environment for algorithm development, data visualization, data analysis, and numerical computation. Using MATLAB, you can solve technical computing problems faster than with traditional programming languages, such as C, C++, and Fortran.

You can use MATLAB in a wide range of applications, including signal and image processing, communications, control design, test and measurement, financial modeling and analysis, and computational biology. Add-on toolboxes (collections of special-purpose MATLAB functions) extend the MATLAB environment to solve particular classes of problems in these application areas.

MATLAB provides a number of features for documenting and sharing your work. You can integrate your MATLAB code with other languages and applications, and distribute your MATLAB algorithms and applications.



### Usage

Unfortunately, maxNumCompThreads() call is deprecated and may not work as desired. Matlab will try to use all available CPUs significantly affecting the performance of other jobs located on the same node. In order to prevent this from happening it is advisable to add the following Loadleveler directive:
#@ node_usage=not_shared




### Example jobs

#### Job: fftex ([repository link](https://github.com/nesi/applications/tree/master/MATLAB/jobs/fftex))

##### Job description ([download](https://raw.github.com/nesi/applications/master/MATLAB/jobs/fftex/job.ll))

```
#@ shell = /bin/bash
#@ class = gpu
#@ group = nesi
#@ account_no = uoa
#@ wall_clock_limit = 00:30:00
#@ resources = ConsumableMemory(4096mb) ConsumableVirtualMemory(4096mb) GPUDev(1)
#@ job_type = serial
#@ parallel_threads = 4
#@ initialdir = ~
#@ output = stdout.txt
#@ error = stderr.txt
#@ queue
 
# Enforce memory constraints for jobs running on single nodes. Value is in KB
let "limit = 4096 * 1024"
ulimit -v ${limit} -m ${limit}
 
# choose the right module
# This example is for the Faculty of Science, version 2012a
# Do 'module available' to see which versions are available

module load MATLAB/UoA-FoS-R2012a
matlab -nodesktop -nosplash -r fftex

```

##### Input file(s)

 * fftex.m ([download](https://raw.github.com/nesi/applications/master/MATLAB/jobs/fftex/files/fftex.m))




