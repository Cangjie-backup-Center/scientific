all: rnglib ranlib pdflib cdflib besselj linpackd asa111 mt19937 utils lapack openblas cephes

rnglib: src/thirdParty/rnglib/rnglib.c
	gcc -O2 src/thirdParty/rnglib/rnglib.c -shared -fPIC -o src/thirdParty/solib/librng.so

ranlib: rnglib src/thirdParty/ranlib/ranlib.c
	gcc -O2 src/thirdParty/ranlib/ranlib.c -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libran.so

pdflib: rnglib src/thirdParty/pdflib/pdflib.c
	gcc -O2 src/thirdParty/pdflib/pdflib.c -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libpdf.so

cdflib: src/thirdParty/cdflib/cdflib.c
	gcc -O2 src/thirdParty/cdflib/cdflib.c -shared -fPIC -o src/thirdParty/solib/libcdf.so

besselj: src/thirdParty/besselj/besselj.c
	gcc -O2 src/thirdParty/besselj/besselj.c -shared -fPIC -o src/thirdParty/solib/libbesselj.so

linpackd: src/thirdParty/linpackd/blas0.c src/thirdParty/linpackd/blas1_d.c src/thirdParty/linpackd/linpack_d.c
	gcc -O2 src/thirdParty/linpackd/*.c -shared -fPIC -o src/thirdParty/solib/liblinpackd.so

asa111: src/thirdParty/asa111/asa111.c
	gcc -O2 src/thirdParty/asa111/asa111.c -shared -fPIC -o src/thirdParty/solib/libasa111.so

mt19937: src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c
	gcc -O2 src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c -shared -fPIC -o src/thirdParty/solib/libmt19937.so

utils: src/utils/utils.c
	gcc -O2 src/utils/utils.c -shared -fPIC -o src/thirdParty/solib/libutils.so

lapack: src/thirdParty/lapack
	cd src/thirdParty/lapack; mkdir -p build; cd build; cmake .. -DLAPACKE=ON -DCBLAS=ON -DBUILD_SHARED_LIBS=ON; make -j4;
	cd src/thirdParty/lapack/build/lib; cp liblapack.so.3.10.0 ../../../solib/liblapack.so; cp liblapacke.so.3.10.0 ../../../solib/liblapacke.so; cp libblas.so.3.10.0 ../../../solib/libblas.so; cp libcblas.so.3.10.0 ../../../solib/libcblas.so;

openblas:
	cd src/thirdParty; git clone https://gitee.com/wxyMoscow/open-blas.git; cd open-blas; make -j4;
	cd src/thirdParty/open-blas; cp libopenblas.so ../solib/libopenblas.so; cp libopenblas.so.0 ../solib/libopenblas.so.0;

cephes: src/thirdParty/cephes
	cd src/thirdParty/cephes; git clone https://gitee.com/xiongjinggitee/cephes; cd cephes/src; make libmd.a; gcc *.o -fPIC -shared -o libcephes.so; cp libcephes.so ../solib/libcephes.so; rm -f *.o