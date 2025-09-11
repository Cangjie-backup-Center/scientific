#ifndef _SEMILOGXY_WRAPPER_H
#define _SEMILOGXY_WRAPPER_H

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_semilogx(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

class matplot::line* c_semilogy(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif