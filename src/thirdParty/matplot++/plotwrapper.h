#ifndef _PLOT_WRAPPER_H__
#define _PLOT_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_hold(bool v);

void c_show();

double* c_linspace(double d1, double d2, size_t n);

void c_title(char* str);

void c_xlabel(char* str);

void c_xticks(double* ticks, size_t len);

void c_xticklabels(char** ticks, size_t len);

double* c_transform(double* x, size_t x_len, double (*f)(double));

double c_truncate(double x, double lower_bound, double upper_bound);

// struct _keyword_equal_type;
// void _axis(_keyword_equal_type);

#ifdef __cplusplus
};
#endif
#endif