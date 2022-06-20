#ifndef _PARALLEL_PLOT_WRAPPER_H_
#define _PARALLEL_PLOT_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::parallel_lines* c_parallelplot(double* x, size_t x_row, size_t x_col);

class matplot::parallel_lines* c_parallelplot_color(double* x, size_t x_row, size_t x_col, double* color, size_t col_size);

class matplot::axis_type** c_parallel_lines_axis(class matplot::parallel_lines* pline);

class matplot::axis_type* c_axis_type_tick_values(class matplot::axis_type* axis, double* tick_values, size_t len);

class matplot::axis_type* c_axis_type_ticklabels(class matplot::axis_type* axis, char** ticklabels, size_t len);

class matplot::axis_type* c_zero_axis(class matplot::axis_type* ptr, bool zero_axis);

#ifdef __cplusplus
};
#endif
#endif