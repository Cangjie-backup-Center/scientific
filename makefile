all: rnglib ranlib pdflib besselj linpackd asa111 mt19937 utils

rnglib: src/thirdParty/rnglib/rnglib.c
	gcc src/thirdParty/rnglib/rnglib.c -shared -fPIC -o src/thirdParty/solib/librng.so

ranlib: rnglib src/thirdParty/ranlib/ranlib.c
	gcc src/thirdParty/ranlib/ranlib.c -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libran.so

pdflib: rnglib src/thirdParty/pdflib/pdflib.c
	gcc src/thirdParty/pdflib/pdflib.c -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libpdf.so

cdflib: rnglib src/thirdParty/pdflib/cdflib.c
	gcc src/thirdParty/pdflib/cdflib.c -shared -fPIC -o src/thirdParty/solib/libcdf.so

besselj: src/thirdParty/besselj/besselj.c
	gcc src/thirdParty/besselj/besselj.c -shared -fPIC -o src/thirdParty/solib/libbesselj.so

linpackd: src/thirdParty/linpackd/blas0.c src/thirdParty/linpackd/blas1_d.c src/thirdParty/linpackd/linpack_d.c
	gcc src/thirdParty/linpackd/*.c -shared -fPIC -o src/thirdParty/solib/liblinpackd.so

asa111: src/thirdParty/asa111/asa111.c
	gcc src/thirdParty/asa111/asa111.c -shared -fPIC -o src/thirdParty/solib/libasa111.so

mt19937: src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c
	gcc src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c -shared -fPIC -o src/thirdParty/solib/libmt19937.so

utils: src/utils/utils.c
	gcc src/utils/utils.c -shared -fPIC -o src/thirdParty/solib/libutils.so
