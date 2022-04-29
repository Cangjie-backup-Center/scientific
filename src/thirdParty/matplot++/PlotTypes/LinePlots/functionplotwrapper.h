#ifndef _FUNC_PLOT_WRAPPER_H
#define _FUNC_PLOT_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

typedef double (*func)(double);

class matplot::line* c_fplot(func f, double start, double end, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif