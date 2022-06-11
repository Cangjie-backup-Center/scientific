#ifndef _STAIRS_WRAPPER_H_
#define _STAIRS_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::stair* c_stairs_y(double* y, size_t y_len, char* line_spec);

class matplot::stair* c_stairs(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

class matplot::stair* c_axes_stairs(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

class matplot::stair** c_stairs_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec);

class matplot::stair** c_stairs_ys(double* y, size_t row, size_t col, char* line_spec);

class matplot::stair** c_stairs_xs_ys(double* x, double* y, size_t row, size_t col, char* line_spec);

class matplot::stair* c_stair_style(matplot::stair* stair, char* c_style);

void c_figure();

#ifdef __cplusplus
}
#endif

#endif