#%Module
#
# Loads environment to build MPASSIT on native Azure Cyclecloud
#

module use /shared/spack-stack-1.9.2/envs/ue-gcc9-az/install/modulefiles/Core

if {![info exists ::env(LMOD_VERSION_MAJOR)]} {
    module load stack-gcc/9.2.0
    module load stack-openmpi/4.1.7a1
    module load cmake/3.31.7
    module load esmf/8.8.0
} else {
    depends-on stack-gcc/9.2.0
    depends-on stack-openmpi/4.1.7a1
    depends-on cmake/3.31.7
    depends-on esmf/8.8.0
}

setenv CMAKE_C_COMPILER {mpicc}
setenv CMAKE_CXX_COMPILER {mpic++}
setenv CMAKE_Fortran_COMPILER {mpifort}
