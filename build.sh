#!/usr/bin/env bash

set -e

mkdir -p build
pushd build > /dev/null

SDLInclude="-I../libraries/SDL-release-3.4.8/include"
GLADInclude="-I../libraries/glad/include"
GLMInclude="-I../libraries/glm-1.0.1-light"
STBInclude="-I../libraries/stb"
JSONInclude="-I../libraries/json"

IncludeDirectories="$SDLInclude $GLADInclude $GLMInclude $STBInclude $JSONInclude"

SDLSource="../libraries/SDL-release-3.4.8"
SDLBuild="SDL"

if [ ! -f "$SDLBuild/libSDL3.so" ]; then
    echo "BUILDING SDL3 (first build only)..."
    cmake -S "$SDLSource" -B "$SDLBuild" -DCMAKE_BUILD_TYPE=Release \
        -DSDL_SHARED=ON -DSDL_STATIC=OFF -DSDL_TEST_LIBRARY=OFF -DSDL_TESTS=OFF -DSDL_EXAMPLES=OFF
    cmake --build "$SDLBuild" -j"$(nproc)"
fi

echo "COPYING SDL3 TO BUILD DIRECTORY..."
cp -Pu "$SDLBuild"/libSDL3.so* .

echo "COPYING ASSETS TO BUILD DIRECTORY..."
cp -ru ../assets/. ./assets/

echo "COPYING SHADERS TO BUILD DIRECTORY..."
cp -ru ../src/shaders/. ./shaders/

echo "BUILDING..."

# Debug build
# -fsanitize=address,undefined,integer
clang++ -g -O0 -Wall -Wextra -Werror -Wno-unused-variable -Wno-unused-parameter -Wno-unused-value -Wno-unknown-warning-option -Wno-unused-but-set-global -fno-omit-frame-pointer\
    ../src/main.cpp \
    ../src/scoundrel.cpp \
    ../src/log.cpp \
    ../src/application.cpp \
    ../src/renderer.cpp \
    ../src/camera.cpp \
    ../src/mouse.cpp \
    ../src/keyboard.cpp \
    ../src/audio.cpp \
    ../src/asset_manager.cpp \
    ../src/helpers.cpp \
    ../src/bitmap_font.cpp \
    ../src/animation.cpp \
    ../src/card.cpp \
    -x c ../libraries/glad/src/glad.c \
    $IncludeDirectories \
    -L. \
    -lSDL3 \
    -Wl,-rpath,'$ORIGIN' \
    -o scoundrel

popd > /dev/null
