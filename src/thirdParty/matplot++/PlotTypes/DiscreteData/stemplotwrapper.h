#ifndef _STEM_PLOT_WRAPPER_H_
#define _STEM_PLOT_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_stemplot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

class matplot::line** c_stemplot_ys(double* y, size_t row, size_t col, char* line_spec);

class matplot::line** c_stemplot_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec);

class matplot::line* c_axes_stemplot(class matplot::axes_type* axes, double* x, size_t x_len, 
                                    double* y, size_t y_len, char* line_spec);

class matplot::axes_type* c_gca();

#ifdef __cplusplus
}
#endif

#endif