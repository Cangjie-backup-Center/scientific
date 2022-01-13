#！/bin/bash
cd src/thirdParty/matplot++
if [ ! -d "./build" ]; then
    mkdir build
fi
cd build
cmake ..
make -j4
mv libcjmat.so ../../solib
cd ../../../..
