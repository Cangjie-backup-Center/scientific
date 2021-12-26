#ifndef _HIST_WRAPPER_H__
#define _HIST_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::histogram* c_hist(double* x, size_t x_len, char* binning_algorithm, char* normalization);

#ifdef __cplusplus
};
#endif
#endif
