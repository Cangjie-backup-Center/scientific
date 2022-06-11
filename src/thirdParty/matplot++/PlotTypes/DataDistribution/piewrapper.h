#ifndef _PIE_WRAPPER_H_
#define _PIE_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_pie_ex(double* x, double* explode, size_t len);

void c_pie_ex_labels(double* x, double* explode, char** labels, size_t len);

#ifdef __cplusplus
};
#endif
#endif