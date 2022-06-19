#ifndef _MATPLOT_COMMON_H
#define _MATPLOT_COMMON_H

#include <vector>

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void copy_matrix(double* x, size_t row, size_t col, std::vector<std::vector<double>> *a);

std::vector<std::vector<double>> p_tensor_to_vec(double* p, int row, int col);

#ifdef __cplusplus
}
#endif

#endif