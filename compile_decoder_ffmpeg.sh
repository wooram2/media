#! /usr/bin/env bash

export FFMPEG_MODULE_PATH="$(pwd)/libraries/decoder_ffmpeg/src/main"
export NDK_PATH="/Users/nhn/Library/Android/sdk/ndk/27.0.12077973"
export HOST_PLATFORM="darwin-x86_64"
export ANDROID_ABI=21
export ENABLED_DECODERS=(speex mp3 aac ac3 eac3 dca opus vorbis flac alac pcm_mulaw pcm_alaw)

cd "${FFMPEG_MODULE_PATH}/jni"
git clone git://source.ffmpeg.org/ffmpeg --branch=release/6.0 --depth=1
./build_ffmpeg.sh "${FFMPEG_MODULE_PATH}" "${NDK_PATH}" "${HOST_PLATFORM}" "${ANDROID_ABI}" "${ENABLED_DECODERS[@]}"