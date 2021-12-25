#ifndef _PLOT_WRAPPER_H__
#define _PLOT_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void _plot(double* _x, size_t x_len, double* _y, size_t y_len, char* _line_spec);

void _hold(bool _v);

void _show();

double* _linspace(double _d1, double _d2, size_t _n);

void _title(char* _str);

void _xlabel(char* _str);

void _xticks(double* _ticks, size_t _len);

void _xticklabels(char** _ticks, size_t _len);

double* _transform(double* _x, size_t x_len, double (*_f)(double));

double _truncate(double _x, double _lower_bound, double _upper_bound);

// struct _keyword_equal_type;
// void _axis(_keyword_equal_type);

#ifdef __cplusplus
};
#endif
#endif