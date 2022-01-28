#ifndef _SCATTER_WRAPPER_H
#define _SCATTER_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter(double* x, size_t x_len, double* y, size_t y_len);

class matplot::line* c_scatter_with_size(double* x, size_t x_len, double* y, size_t y_len, double* sz, size_t sz_len);

class matplot::line* c_scatter_with_size_and_color(double* x, double* y, double* sz, double* color, size_t len);

class matplot::line* c_scatter_with_Size_and_color(double* x, double* y, int sz, double* color, size_t len);

class matplot::line* c_scatter_with_Size(double* x, double* y, int sz, size_t len);

#ifdef __cplusplus
}
#endif

#endif