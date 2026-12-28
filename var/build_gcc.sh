#!/bin/bash
#Usage: ./build_gcc.sh with GMP and MPFR installed as specified below, a non-default GCC compiler, and the static linkage (do NOT use as-is)
cd ../../libpvn/src
make COMPILER=gcc COMPILER_SUFFIX=$1 NDEBUG=3 VECLEN=64 SAFE=SV2,NRM STATIC="-s -z undefs" GMP=$HOME/gnu/lib MPFR=$HOME/gnu/lib MPC=$HOME/gnu/lib clean
make COMPILER=gcc COMPILER_SUFFIX=$1 NDEBUG=3 VECLEN=64 SAFE=SV2,NRM STATIC="-s -z undefs" GMP=$HOME/gnu/lib MPFR=$HOME/gnu/lib MPC=$HOME/gnu/lib -j
cd ../../VKASDET2/src
make clean
make -j
