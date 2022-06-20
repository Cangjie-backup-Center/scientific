#include <stdlib.h>
#include <stdio.h>

void c_writeComplex(size_t ptr, double real, double imag) {
    *((double*) ptr) = real;
    *((double*) (ptr + 8)) = imag;
}

double c_getComplexReal(size_t ptr) {
    return *((double*) ptr);
}

double c_getComplexImag(size_t ptr) {
    return *((double*) (ptr + 8));
}
