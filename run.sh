#！/bin/bash
make all
cd src/thirdParty/matplot++
if [ ! -d "./build" ]; then
mkdir build
fi
cd build
cmake ..
sudo cmake --build . -j8
mv libcjmat.so ../../solib
cd ..
rm -rf ./build
echo -e "\033[32m build success! \033[0m"