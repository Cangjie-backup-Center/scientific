#ifndef _BINSCATTER_WRAPPER_H_
#define _BINSCATTER_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::axes_object_handle> axes_object_handles;

class matplot::axes_object* c_binscatter(double* x, size_t x_len, double* y, size_t y_len);

class matplot::axes_object* c_binscatter_algo_style(double* x, size_t x_len, double* y, size_t y_len,
                                                    char* binning_algorithm, char* binscatter_style,
                                                    char* normalization);

class matplot::axes_object* c_binscatter_bins_style(double* x, size_t x_len, double* y, size_t y_len,
                                                    size_t nbins_x, size_t nbins_y,
                                                    char* binscatter_style, char* normalization);

// void c_colormap(matplot::axes_type* axes);

#ifdef __cplusplus
};
#endif
#endif