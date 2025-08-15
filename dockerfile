FROM ubuntu:22.04

WORKDIR /app

RUN apt-get update && \
    apt-get install -y \
    build-essential \
    gcc-multilib \
    g++-multilib \
    cmake \
    git \
    make

RUN apt-get remove binutils-arm-none-eabi \ 
    gcc-arm-none-eabi
RUN apt-get install software-properties-common -y
RUN apt-get update
RUN add-apt-repository ppa:team-gcc-arm-embedded/ppa
RUN apt-get install -y gcc-arm-none-eabi \
    gdb-arm-none-eabi

ENV CC=arm-none-eabi-gcc
ENV CXX=arm-none-eabi-g++
ENV AR=arm-none-eabi-ar
ENV OBJCOPY=arm-none-eabi-objcopy
ENV SIZE=arm-none-eabi-size

COPY tomsfastmath /app/tomsfastmath
WORKDIR /app/tomsfastmath

RUN make CFLAGS="-Wall -W -Wshadow -Isrc/headers -mcpu=cortex-m33 -mthumb -mfloat-abi=hard -Os -ffunction-sections -fdata-sections -DTFM_SMALL_SET -DTFM_NO_ASM -DTFM_SMALL_MONT -DTFM_NO_ECC"

RUN mkdir library_output
RUN cp /app/tomsfastmath/src/headers/tfm.h library_output/
RUN cp /app/tomsfastmath/libtfm.a library_output/
