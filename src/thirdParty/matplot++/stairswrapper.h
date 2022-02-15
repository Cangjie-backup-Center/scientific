#ifndef _STAIRS_WRAPPER_H_
#define _STAIRS_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_stairs(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_stairs_y(double* y, size_t row, size_t col, char* line_spec);

void c_figure();

#ifdef __cplusplus
}
#endif

#endif