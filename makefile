all: rnglib ranlib pdflib

rnglib: src/thirdParty/rnglib/rnglib.c
	gcc src/thirdParty/rnglib/* -shared -fPIC -o src/thirdParty/solib/librng.so

ranlib: rnglib src/thirdParty/ranlib/ranlib.c
	gcc src/thirdParty/ranlib/* -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libran.so

pdflib: rnglib src/thirdParty/pdflib/pdflib.c
	gcc src/thirdParty/pdflib/* -shared -fPIC -Irnglib -lrng -L./src/thirdParty/solib -o src/thirdParty/solib/libpdf.so
