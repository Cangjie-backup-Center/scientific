#ifndef _POLARLINE_WRAPPER_H
#define _POLARLINE_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_polarplot(double* theta, size_t theta_len, double* rho, size_t rho_len, char* line_spec);

class matplot::line* c_polarplot_rho(double* rho, size_t rho_len, char* line_spec);

void c_compass(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_ezpolar(char* func);

#ifdef __cplusplus
}
#endif

#endif