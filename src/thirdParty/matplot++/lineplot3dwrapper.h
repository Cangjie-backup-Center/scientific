#ifndef _LINE_PLOT_3D_WRAPPER_H_
#define _LINE_PLOT_3D_WRAPPER_H_

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_plot3(double* x, size_t x_len, double* y, size_t y_len,
                            double* z, size_t z_len, char* line_spec);

void c_zlabel(char* str);

void c_axes_zlabel(matplot::axes_type* axes, char* str);

class matplot::line* c_axes_plot3(matplot::axes_type* axes, double* x, size_t x_len,
                                double* y, size_t y_len, double* z, size_t z_len, char* line_spec);

#ifdef __cplusplus
};
#endif
#endif