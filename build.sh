#!/bin/bash
set -e  # 一旦出错就退出

# 构建输出目录
BUILD_DIR="build"

echo "==> 清理旧的构建目录..."
rm -rf ${BUILD_DIR}

echo "==> 创建构建目录..."
mkdir -p ${BUILD_DIR}
cd ${BUILD_DIR}

echo "==> 运行 CMake..."
cmake ..

echo "==> 编译..."
make -j$(nproc)

echo "==> 编译完成，可执行文件位置：${BUILD_DIR}"
