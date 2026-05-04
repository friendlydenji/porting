#!/bin/bash
# Builds OpenCV v4.9.0 for QNX
# Outputs libopencv_core.so, libopencv_imgcodecs.so, libopencv_imgproc.so, and libopencv_plot.so to the SDK's opensource/opencv directory

cd "$(dirname "$0")"
BUILD_SCRIPT_DIR="$(pwd)"

if [[ ! -e "opencv-4.9.0.zip" ]]; then
  wget https://github.com/opencv/opencv/archive/4.9.0.zip --output-document opencv-4.9.0.zip
fi

if [[ ! -e "opencv_contrib-4.9.0.zip" ]]; then
  wget https://github.com/opencv/opencv_contrib/archive/refs/tags/4.9.0.zip --output-document opencv_contrib-4.9.0.zip
fi

if [[ ! -d "opencv-4.9.0" ]]; then
  unzip opencv-4.9.0.zip
  cd ${BUILD_SCRIPT_DIR}/opencv-4.9.0
  patch -p1 <${BUILD_SCRIPT_DIR}/0001-OpenCV-Support-QNX-7.1-SDP.patch
  cd ${BUILD_SCRIPT_DIR}
fi

if [[ ! -d "opencv_contrib-4.9.0" ]]; then
  unzip opencv_contrib-4.9.0.zip
fi

if [[ ! -d "build" ]]; then
  rm -rf build
fi
mkdir build
cd build

source ~/qnx800/qnxsdp-env.sh

cmake ${BUILD_SCRIPT_DIR}/opencv-4.9.0 \
  -DCMAKE_TOOLCHAIN_FILE=${BUILD_SCRIPT_DIR}/qnx.cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=${BUILD_SCRIPT_DIR}/opencv/4.9.0/aarch64-qcc-qnx \
  -DOPENCV_EXTRA_MODULES_PATH=${BUILD_SCRIPT_DIR}/opencv_contrib-4.9.0/modules \
  -DBUILD_LIST=core,imgcodecs,imgproc,plot \
  -DBUILD_SHARED_LIBS=ON \
  -DBUILD_TESTS=OFF \
  -DBUILD_PERF_TESTS=OFF \
  -DBUILD_EXAMPLES=OFF \
  -DBUILD_opencv_apps=OFF \
  -DWITH_TBB=OFF \
  -DWITH_IPP=OFF \
  -DWITH_OPENCL=OFF \
  -DWITH_OPENMP=OFF \
  -DWITH_V4L=OFF \
  -DWITH_GSTREAMER=OFF \
  -DWITH_FFMPEG=OFF \
  -DWITH_QT=OFF \
  -DWITH_GTK=OFF \
  -DWITH_EIGEN=OFF \
  -DWITH_JPEG=ON \
  -DWITH_PNG=ON \
  -DWITH_TIFF=ON \
  -DWITH_WEBP=OFF \
  -DWITH_OPENEXR=OFF \
  -DENABLE_NEON=ON

cmake --build . -t install -j$(nproc)
