#ifndef _PARALLEL_PLOT_WRAPPER_H_
#define _PARALLEL_PLOT_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_parallelplot(double* x, size_t x_row, size_t x_col);

void c_parallelplot_color(double* x, size_t x_row, size_t x_col, double* color, size_t col_size);
#ifdef __cplusplus
};
#endif
#endif