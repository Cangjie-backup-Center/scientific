#ifndef _BAR_WRAPPER_H
#define _BAR_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::bars_handle> bars_handles;

class matplot::bars* c_bar_y(double* y, size_t len_y);

class matplot::bars* c_bar_x_y(double* x, double* y, size_t len);

class matplot::bars* c_bar_y_num(double* y, size_t len, double number);

class matplot::bars* c_bar_ys(double* y, size_t row, size_t col);

void c_barstacked_ys(double* y, size_t row, size_t col);

void c_barstacked_x_ys(double* x, size_t len, double* y, size_t row, size_t col);

#ifdef __cplusplus
}
#endif

#endif