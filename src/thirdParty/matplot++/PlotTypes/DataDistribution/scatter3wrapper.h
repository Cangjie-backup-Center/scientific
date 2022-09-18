#ifndef _SCATTER_3D_WRAPPER_H_
#define _SCATTER_3D_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter3(double* x, size_t x_len, double* y, size_t y_len, 
                                double* z, size_t z_len, char* line_spec);

class matplot::line* c_scatter3_with_size(double* x, size_t x_len, double* y, size_t y_len, 
                                          double* z, size_t z_len, double* sz, size_t sz_len, char* line_spec);

class matplot::line* c_scatter3_with_size_color(
    double* x, double* y, double* z, double* sz, double* color, size_t len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif