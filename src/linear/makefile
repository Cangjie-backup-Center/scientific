all: linpack_d blas0 blas1 dchdc clear

linpack_d: linpackd/linpack_d.c
	gcc -c -I./include linpackd/linpack_d.c

blas0: linpackd/blas0.c
	gcc -c -I./include linpackd/blas0.c

blas1: linpackd/blas1_d.c
	gcc -c -I./include linpackd/blas1_d.c

dchdc: linpack_d.o blas1_d.o blas0.o dchdc.cj
	cjc linpack_d.o blas1_d.o blas0.o dchdc.cj -o dchdc

clear: 
	rm *.o *.cjo
	
