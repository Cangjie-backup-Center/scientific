 gcc -O3 -I. -I../include -c -o example_DGESV_colmajor.o example_DGESV_colmajor.c


gfortran -O2 -frecursive  -o xexample_DGESV_colmajor example_DGESV_colmajor.o ../thirdParty/solib/liblapacke.so ../thirdParty/solib/liblapack.so ../thirdParty/solib/libblas.so 
