#ifndef _PLOT_WRAPPER_H__
#define _PLOT_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void* c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_hold(bool v);

void c_show();

void c_title(char* str);

void c_xlabel(char* str);

void c_xticks(double* ticks, size_t len);

void c_xticklabels(char** ticks, size_t len);

void* c_marker_indices(class matplot::line* line_handle, size_t* marker_indices, size_t m_len);

// struct _keyword_equal_type;
// void _axis(_keyword_equal_type);

#ifdef __cplusplus
};
#endif
#endif