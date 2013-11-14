
Abaqus (formerly ABAQUS) is a software suite for finite element analysis and computer-aided engineering, originally released in 1978. The name and logo of this software are based on the abacus calculation tool. 
### Details

 * **Homepage**:  http://www.3ds.com/products-services/simulia/portfolio/abaqus 
 * **Versions available**:
   * 6.10-EF1
   * 6.13
 * **Licensing**: Commercial #

### Usage

Interactive with CAE

You can run CAE in interactive mode on one of our build nodes. This is only for design purposes.
Icon

If you want to test your model you must submit it as a job.
Instructions

#### Connect to the login node with X forwarding enabled.

    ssh -Y you@login.uoa.nesi.org.nz

Then connect to one of the build nodes:

    ssh -Y build-gpu-p

Load the Abaqus module

    module load Abaqus/6.10-EF1

Start Abaqus CAE

    abq610ef1.exe cae

Icon

This doesn't seem to work with Mac OS X

