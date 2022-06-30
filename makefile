all: rnglib ranlib pdflib cdflib besselj linpackd asa111 mt19937 utils cephes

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

pocketfft: src/thirdParty/pocketfft/pocketfft.c src/thirdParty/pocketfft/pocketfft.h
	gcc -O2 src/thirdParty/pocketfft/pocketfft.c src/thirdParty/pocketfft/pocketfft.h -shared -fPIC -o src/thirdParty/solib/libpocketfft.so

utils: src/utils/utils.c
	gcc -O2 src/utils/utils.c -shared -fPIC -o src/thirdParty/solib/libutils.so

cephes: src/thirdParty/cephes
	cd src/thirdParty/cephes; git clone https://gitee.com/xiongjinggitee/cephes; cd cephes; make libmd.a; gcc *.o -fPIC -shared -o libcephes.so; cp libcephes.so ../../solib/libcephes.so; rm -f *.o