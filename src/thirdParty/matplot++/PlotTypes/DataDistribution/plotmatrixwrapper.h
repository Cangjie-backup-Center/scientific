#ifndef _PLOT_MATRIX_WRAPPER_H_
#define _PLOT_MATRIX_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::matrix_handle> matrix_handles;

void c_plotmatrix(double* x, size_t x_row, size_t x_col, 
                  double* y, size_t y_row, size_t y_col, char* line_spec);

void c_plotmatrix_x(double* x, size_t x_row, size_t x_col, 
                    char* line_spec);

class matplot::matrix* c_heatmap(double* x, size_t x_row, size_t x_col);

void c_normalization(matplot::matrix* matrix, char* str_color_normalization);

matplot::matrix_handle find_matrix_handle(matplot::matrix* matrix);

#ifdef __cplusplus
};
#endif
#endif