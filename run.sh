#！/bin/bash
make all
cd src/thirdParty/matplot++
if [ ! -d "./build" ]; then
    mkdir build
    cd build
    cmake ..
    cd ..
fi
cd build
make -j4
mv libcjmat.so ../../solib
cd ../../../..
