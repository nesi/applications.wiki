
### Details

 * **Homepage**:  http://www.3ds.com/products-services/simulia/portfolio/abaqus 
     * **Versions available**:
   * 6.10-EF1
       * 6.13
             * **Licensing**: Commercial    


### Description

Abaqus FEA (formerly ABAQUS) is a suite of software applications for finite element analysis and computer-aided engineering,
originally released in 1978. The Abaqus product suite consists of four core software products:

 * Abaqus/CAE, or "Complete Abaqus Environment". It is a software application used for both the modeling and analysis of mechanical components and assemblies (pre-processing) and visualizing the finite element analysis result. A subset of Abaqus/CAE including only the post-processing module can be launched independently in the Abaqus/Viewer product.
 * Abaqus/CFD, a Computational Fluid Dynamics software application which is new to Abaqus 6.10
 * Abaqus/Standard, a general-purpose Finite-Element analyzer that employs implicit integration scheme (traditional).
 * Abaqus/Explicit, a special-purpose Finite-Element analyzer that employs explicit integration scheme to solve highly nonlinear systems with many complex contacts under transient loads.

The Abaqus products use the open-source scripting language Python for scripting and customization.
Abaqus/CAE uses the fox-toolkit for GUI development.




### Usage

##### Interactive with CAE

You can run CAE in interactive mode on one of our build nodes. This is only for design purposes.

NOTE: If you want to test your model you must submit it as a job.

##### Instructions

Connect to the login node with X forwarding enabled.

    ssh -Y you@login.uoa.nesi.org.nz

Then connect to one of the build nodes:

    ssh -Y build-gpu-p

Load the Abaqus module

    module load Abaqus/6.10-EF1

Start Abaqus CAE

    abq610ef1.exe cae

NOTE: This doesn't seem to work with Mac OS X

