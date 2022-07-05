#！/bin/bash
# matplot++
cd src/thirdParty/matplot++
if [ ! -d "./build" ]; then
    mkdir build
fi
cd build
cmake ..
make -j4
mv libcjmat.so ../../solib
cd ../../../..

# openblas
cd src/thirdParty
if [ ! -d "./open-blas" ]
then
    git clone https://gitee.com/wxyMoscow/open-blas.git
    cd open-blas
    make
else
    cd open-blas
    git pull
    make
fi
cp libopenblas.so ../solib/libopenblas.so
cp libopenblas.so.0 ../solib/libopenblas.so.0
cd ../../..

# cephes
cd src/thirdParty/cephes
git clone https://gitee.com/xiongjinggitee/cephes
cd cephes
make libmd.a
gcc *.o -fPIC -shared -o libcephes.so
cp libcephes.so ../../solib/libcephes.so
rm -f *.o
cd ../../../..