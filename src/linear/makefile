all: linpack_d blas0 blas1 dchex clear

linpack_d: linpackd/linpack_d.c
	gcc -c -I./include linpackd/linpack_d.c

blas0: linpackd/blas0.c
	gcc -c -I./include linpackd/blas0.c

blas1: linpackd/blas1_d.c
	gcc -c -I./include linpackd/blas1_d.c

dchdc: linpack_d.o blas1_d.o blas0.o test/cktest.cj linearbase.cj dchdc.cj
	cjc linpack_d.o blas1_d.o blas0.o test/cktest.cj linearbase.cj dchdc.cj -o bin/cktest

dchex: linpack_d.o blas1_d.o blas0.o test/cktest.cj linearbase.cj dchdc.cj dchex.cj
	cjc linpack_d.o blas1_d.o blas0.o test/dchextest.cj linearbase.cj dchdc.cj dchex.cj -o bin/dchextest

# cholesky: linpack_d blas1 blas0 cholesky.cj
# 	cjc linpack_d.o blas1_d.o blas0.o cholesky.cj -o bin/cholesky

clear: 
	rm *.o
	rm bin/*.cjo
	
