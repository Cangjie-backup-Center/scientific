#ifndef _BINSCATTER_WRAPPER_H_
#define _BINSCATTER_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::axes_object* c_binscatter(double* x, size_t x_len, double* y, size_t y_len);

#ifdef __cplusplus
};
#endif
#endif