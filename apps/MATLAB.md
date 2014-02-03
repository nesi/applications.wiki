

### Details

 * **Homepage**:  http://www.mathworks.com.au/products/matlab/ 
 * **Versions available**:
   * UoA-FoE
   * UoA-FoE-R2012b
   * UoA-FoS
   * UoA-FoS-R2012a
   * UoA-FoS-R2012a-prev
   * UoA-FoS-R2012a-test
   * UoA-FoS-R2013a
 * **Licensing**: Commercial

MATLAB is a high-level technical computing language and interactive environment for algorithm development, data visualization, data analysis, and numerical computation. Using MATLAB, you can solve technical computing problems faster than with traditional programming languages, such as C, C++, and Fortran.

You can use MATLAB in a wide range of applications, including signal and image processing, communications, control design, test and measurement, financial modeling and analysis, and computational biology. Add-on toolboxes (collections of special-purpose MATLAB functions) extend the MATLAB environment to solve particular classes of problems in these application areas.

MATLAB provides a number of features for documenting and sharing your work. You can integrate your MATLAB code with other languages and applications, and distribute your MATLAB algorithms and applications.



### Usage

#### Licensing

University of Auckland, Faculty of Science: all versions with FoS 

University of Auckland, Faculty of Engineering: all versions with FoE

#### Single and Multi-core usage

Matlab runs by default in multi-core mode. However, it does not allow to control to amount of CPUs used. This makes that your job may interfere with other users jobs. Therefore, you have have two options:

+ run Matlab with the '-singleCompThread' flag.
+ reserve a whole node, by adding '#@ node_usage=not_shared' to the submission script. 






