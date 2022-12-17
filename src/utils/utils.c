#include <stdlib.h>
#include <stdio.h>

void c_writeComplex64(double* ptr, double real, double imag) {
    *(ptr) = real;
    *((double*)(((void *)ptr) + 8)) = imag;
}

double c_getComplex64Real(double* ptr) {
    return *(ptr);
}

double c_getComplex64Imag(double* ptr) {
    return *((double*)(((void *)ptr) + 8));
}

void c_writeComplex32(float* ptr, float real, float imag) {
    *(ptr) = real;
    *((float*)(((void *)ptr) + 4)) = imag;
}

float c_getComplex32Real(float* ptr) {
    return *(ptr);
}

float c_getComplex32Imag(float* ptr) {
    return *((float*)(((void *)ptr) + 4));
}

float c_readFloat32(float* ptr) {
    return *(ptr);
}

double c_readFloat64(double* ptr) {
    return *(ptr);
}

unsigned char c_readUInt8(unsigned char* ptr) {
    return *(ptr);
}

unsigned short c_readUInt16(unsigned short* ptr) {
    return *(ptr);
}

unsigned int c_readUInt32(unsigned int* ptr) {
    return *(ptr);
}

unsigned long c_readUInt64(unsigned long* ptr) {
    return *(ptr);
}

signed char c_readInt8(signed char* ptr) {
    return *(ptr);
}

signed short c_readInt16(signed short* ptr) {
    return *(ptr);
}

signed int c_readInt32(signed int* ptr) {
    return *(ptr);
}

signed long c_readInt64(signed long* ptr) {
    return *(ptr);
}

void c_writeFloat32(float* ptr, float val) {
    *(ptr) = val;
}

void c_writeFloat64(double* ptr, double val) {
    *(ptr) = val;
}

void c_writeUInt8(unsigned char* ptr, unsigned char val) {
    *(ptr) = val;
}

void c_writeUInt16(unsigned short* ptr, unsigned short val) {
    *(ptr) = val;
}

void c_writeUInt32(unsigned int* ptr, unsigned int val) {
    *(ptr) = val;
}

void c_writeUInt64(unsigned long* ptr, unsigned long val) {
    *(ptr) = val;
}

void c_writeInt8(signed char* ptr, signed char val) {
    *(ptr) = val;
}

void c_writeInt16(signed short* ptr, signed short val) {
    *(ptr) = val;
}

void c_writeInt32(signed int* ptr, signed int val) {
    *(ptr) = val;
}

void c_writeInt64(signed long* ptr, signed long val) {
    *(ptr) = val;
}
