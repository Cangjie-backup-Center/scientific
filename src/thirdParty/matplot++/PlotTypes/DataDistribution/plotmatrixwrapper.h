#ifndef _PLOT_MATRIX_WRAPPER_H_
#define _PLOT_MATRIX_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_plotmatrix(double* x, size_t x_row, size_t x_col, 
                double* y, size_t y_row, size_t y_col, char* line_spec);

void c_heatmap(double* x, size_t x_row, size_t x_col);

#ifdef __cplusplus
};
#endif
#endif