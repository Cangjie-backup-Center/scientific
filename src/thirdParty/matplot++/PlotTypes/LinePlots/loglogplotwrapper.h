#ifndef _LLPLOT_WRAPPER_H
#define _LLPLOT_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_loglog(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_loglog_2(double* x1, double* y1, size_t len_1, double* x2, double* y2, size_t len_2, char* line_spec);

void c_axis_range(double x_start, double x_end, double y_start, double y_end);

#ifdef __cplusplus
}
#endif

#endif