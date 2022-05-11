#ifndef _SCATTER_3D_WRAPPER_H_
#define _SCATTER_3D_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter3(double* x, size_t x_len, double* y, size_t y_len, 
                                double* z, size_t z_len, char* line_spec);
class matplot::line* c_scatter3_with_size(double* x, size_t x_len, double* y, size_t y_len, 
                                        double* z, size_t z_len, double* sz, size_t sz_len, char* line_spec)

// class matplot::line* c_scatter_with_size(double* x, size_t x_len, double* y, size_t y_len, double* sz, size_t sz_len);

// class matplot::line* c_scatter_with_size_and_color(double* x, double* y, double* sz, double* color, size_t len);

// class matplot::line* c_scatter_with_Size_and_color(double* x, double* y, double sz, double* color, size_t len);

// class matplot::line* c_scatter_with_Size(double* x, double* y, double sz, size_t len);

// class matplot::line* c_axes_scatter(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len);

#ifdef __cplusplus
}
#endif

#endif