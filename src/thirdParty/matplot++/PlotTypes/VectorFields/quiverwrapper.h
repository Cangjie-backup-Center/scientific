#ifndef _QUIVER_WRAPPER_H_
#define _QUIVER_WRAPPER_H_

#ifdef __cplusplus
extern "C" {
#endif

void c_quiver(double* x, double* y, double* u, double* v, size_t rows, size_t cols, double scale, char* line_spec);

void c_feather(double* u, double* v, size_t len);

#ifdef __cplusplus
};
#endif
#endif
