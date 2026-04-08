#! /usr/bin/env bash
#
# Author: Larissa Reames CIWRO/NOAA/NSSL/FRDD

#set -eux


CMAKE_FLAGS="-DCMAKE_INSTALL_PREFIX=../ -DEMC_EXEC_DIR=ON -DBUILD_TESTING=OFF -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_Fortran_COMPILER=gfortran -DCMAKE_BUILD_TYPE=Release"


# for a clean build folder
rm -fr ./build
mkdir ./build && cd ./build || exit 0

# do the building
cmake .. ${CMAKE_FLAGS}

make -j 8 VERBOSE=1
make install

exit 0
