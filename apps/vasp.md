<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [Details](#details)
- [Usage](#usage)
- [Example Load-leveler jobs](#example-load-leveler-jobs)
  - [Job: example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/example))](#job-example-repository-linkhttpsgithubcomnesiapplicationstreemaster$applicationjobsexample)
    - [Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/job.ll))](#job-description-downloadhttpsrawgithubcomnesiapplicationsmaster$applicationjobsexamplejobll)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->





### Details

 * **Homepage**:  http://www.vasp.at/ 
 * **Versions available**:
   * 5.2-noarch
   * 5.2.12-sandybridge
   * 5.3.2-sandybridge
   * 5.3.3-ictce-5.4.0-mt
   * 5.3.3-preproduction
   * 5.3.3-sandybridge
 * **Licensing**: not free

The Vienna Ab initio Simulation Package (VASP) is a computer program for atomic scale materials modelling, e.g. electronic structure calculations and quantum-mechanical molecular dynamics, from first principles.

VASP computes an approximate solution to the many-body Schrödinger equation, either within density functional theory (DFT), solving the Kohn-Sham equations, or within the Hartree-Fock (HF) approximation, solving the Roothaan equations. Hybrid functionals that mix the Hartree-Fock approach with density functional theory are implemented as well. Furthermore, Greens functions methods (GW quasiparticles, and ACFDT-RPA) and many-body perturbation theory (2nd-order Møller-Plesset) are available in VASP.

In VASP, central quantities, like the one-electron orbitals, the electronic charge density, and the local potential are expressed in plane wave basis sets. The interactions between the electrons and ions are described using norm-conserving or ultrasoft pseudopotentials, or the projector-augmented-wave method.

To determine the electronic groundstate, VASP makes use of efficient iterative matrix diagonalisation techniques, like the residual minimisation method with direct inversion of the iterative subspace (RMM-DIIS) or blocked Davidson algorithms. These are coupled to highly efficient Broyden and Pulay density mixing schemes to speed up the self-consistency cycle.



### Usage

VASP 4.6, 5.2 and 5.3 are available to certain researchers at the University of Auckland and elsewhere, under the terms of restrictive licences. You should arrange access through your institutional contact person. For example, any University of Auckland staff or students who wish to use VASP should contact Dr Tilo Soehnel.

Your access may be version specific. If you are in doubt about which versions are available to you, check with your institutional contact. If you believe that you should have access to a particular version of VASP on the cluster but cannot get to it, please contact eResearch support personnel.





### Example Load-leveler jobs

#### Job: example ([repository link](https://github.com/nesi/applications/tree/master/$application/jobs/example))

##### Job description ([download](https://raw.github.com/nesi/applications/master/${application}/jobs/example/job.ll))

```
# You don't have write permissions on /share/test/VASP
# copy the dir to your home dir for this test,
# and change the initialdir below


#!/bin/sh
 
#@ job_name         = run33
#@ group            = nesi
#@ account_no       = uoa12345
#@ job_type         = MPICH
#@ node             = 1
#@ tasks_per_node   = 12
#@ resources        = ConsumableMemory(6656mb) ConsumableVirtualMemory(6656mb)
#@ wall_clock_limit = 48:00:00
#@ shell            = /bin/sh
#@ initialdir       = /share/test/VASP/PTGa3Al17_FinalStp
#@ output           = /projects/uoa12345/$(job_name).$(jobid).out
#@ error            = /projects/uoa12345/$(job_name).$(jobid).err
#@ notification     = complete
#@ queue
 
. /etc/profile.d/modules.sh
module load vasp/5.2-noarch
 
ulimit -v 6291456 -m 6291456
MPIRUN vasp.MPI

```


