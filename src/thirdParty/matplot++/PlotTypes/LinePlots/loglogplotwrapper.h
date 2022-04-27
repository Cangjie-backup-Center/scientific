#ifndef _LLPLOT_WRAPPER_H
#define _LLPLOT_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_loglog(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif