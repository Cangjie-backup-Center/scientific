#ifndef _HIST_WRAPPER_H_
#define _HIST_WRAPPER_H_

#include <stdbool.h>
#include <vector>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::histogram_handle> histogram_handles;

class matplot::histogram* c_hist(double* x, size_t x_len, char* binning_algorithm, char* normalization);

#ifdef __cplusplus
};
#endif
#endif
