#！/bin/bash
# matplot++
cd src/thirdParty/matplot++
if [ ! -d "./build" ]; then
    mkdir build
fi
cd build
cmake -G "MinGW Makefiles" ..
mingw32-make -j4
mv libcjmat.dll ../../solib
cd ../../../..

# openblas
cd src/thirdParty/OpenBlas
if [ ! -d "./OpenBlas" ]
then
    git clone https://gitcode.com/gh_mirrors/ope/OpenBLAS.git
    cd OpenBlas
    mingw32-make -j4
else
    cd OpenBlas
    git pull
    mingw32-make -j4
fi
cp libopenblas.dll ../../solib/libopenblas.dll
cd ../../../..
