all: cdflib besselj asa111 mt19937 pocketfft utils

cdflib: src/thirdParty/cdflib/cdflib.c
	gcc -O2 src/thirdParty/cdflib/cdflib.c -shared -fPIC -o src/thirdParty/solib/libcdf.so

besselj: src/thirdParty/besselj/besselj.c
	gcc -O2 src/thirdParty/besselj/besselj.c -shared -fPIC -o src/thirdParty/solib/libbesselj.so

asa111: src/thirdParty/asa111/asa111.c
	gcc -O2 src/thirdParty/asa111/asa111.c -shared -fPIC -o src/thirdParty/solib/libasa111.so

mt19937: src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c
	gcc -O2 src/thirdParty/mt19937/mt19937.c src/thirdParty/mt19937/mt19937-jump.c -shared -fPIC -o src/thirdParty/solib/libmt19937.so

pocketfft: src/thirdParty/pocketfft/pocketfft.c src/thirdParty/pocketfft/pocketfft.h
	gcc -O2 src/thirdParty/pocketfft/pocketfft.c src/thirdParty/pocketfft/pocketfft.h -shared -fPIC -o src/thirdParty/solib/libpocketfft.so

utils: src/utils/utils.c
	gcc -O2 src/utils/utils.c -shared -fPIC -o src/thirdParty/solib/libutils.so

.PHONY: clean
clean:
	rm src/thirdParty/solib/libcdf.so src/thirdParty/solib/libbesselj.so src/thirdParty/solib/libasa111.so src/thirdParty/solib/libmt19937.so src/thirdParty/solib/libpocketfft.so src/thirdParty/solib/libutils.so