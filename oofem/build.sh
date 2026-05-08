# Clone
git clone https://github.com/oofem/oofem.git
cd oofem
git submodule update --init --recursive

# Configure
cmake -B build-riscv \
  -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=../riscv64.cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DBUILD_SHARED_LIBS=OFF \
  -DBUILD_TESTING=OFF

# Build
cmake --build build-riscv -j$(nproc)