#ifndef _POLARSCATTER_WRAPPER_H
#define _POLARSCATTER_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_polarscatter(double* theta, size_t theta_len, double* rho, size_t rho_len, char* line_spec);

class matplot::line* c_polarscatter_sz(double* theta, size_t theta_len, double* rho, size_t rho_len, double sz, char* line_spec);

class matplot::line* c_polarscatter_SZ_COL(double* theta, double* rho, double* sz, double* color, size_t len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif