#ifndef _STAIRS_WRAPPER_H_
#define _STAIRS_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_stairs(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_stairs_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec);

void c_stairs_ys(double* y, size_t row, size_t col, char* line_spec);

void c_stairs_xs_ys(double* x, size_t x_row, size_t x_col, double* y, size_t y_row, size_t y_col, char* line_spec);

void c_figure();

#ifdef __cplusplus
}
#endif

#endif