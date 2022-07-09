#ifndef _POLARHIST_WRAPPER_H
#define _POLARHIST_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::histogram* c_polarhistogram(double* theta, size_t theta_len, size_t nbins);

#ifdef __cplusplus
}
#endif

#endif