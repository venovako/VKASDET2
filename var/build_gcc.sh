#!/bin/bash
#Usage: ./build_gcc.sh with GMP and MPFR installed as specified below, and a non-default GCC-16 compiler
cd ../../libpvn/src
make COMPILER=gcc COMPILER_SUFFIX=-16 NDEBUG=3 VECLEN=64 SAFE=SV2,NRM GMP=$HOME/gnu/lib MPFR=$HOME/gnu/lib MPC=$HOME/gnu/lib clean
make COMPILER=gcc COMPILER_SUFFIX=-16 NDEBUG=3 VECLEN=64 SAFE=SV2,NRM GMP=$HOME/gnu/lib MPFR=$HOME/gnu/lib MPC=$HOME/gnu/lib -j
cd ../../VKASDET2/src
make clean
make -j
