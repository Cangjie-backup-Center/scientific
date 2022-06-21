#include <stdlib.h>
#include <stdio.h>

void c_writeComplex64(size_t ptr, double real, double imag) {
    *((double*) ptr) = real;
    *((double*) (ptr + 8)) = imag;
}

double c_getComplex64Real(size_t ptr) {
    return *((double*) ptr);
}

double c_getComplex64Imag(size_t ptr) {
    return *((double*) (ptr + 8));
}

void c_writeComplex32(size_t ptr, float real, double imag) {
    *((float*) ptr) = real;
    *((float*) (ptr + 4)) = imag;
}

float c_getComplex32Real(size_t ptr) {
    return *((float*) ptr);
}

float c_getComplex32Imag(size_t ptr) {
    return *((float*) ptr);
}
