#ifndef _STEM_PLOT_3D_WRAPPER_H_
#define _STEM_PLOT_3D_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_stemplot3(double* x, size_t x_len, double* y, size_t y_len,
                                double* z, size_t z_len, char* line_spec);

class matplot::line* c_stemplot3_z(double* z, size_t z_len, char* line_spec);

class matplot::line* c_stemplot3_zs(double* z, size_t row, size_t col, char* line_spec);

class matplot::line* c_axes_stemplot3(class matplot::axes_type* axes, double* x, size_t x_len, 
                                    double* y, size_t y_len, double* z, size_t z_len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif