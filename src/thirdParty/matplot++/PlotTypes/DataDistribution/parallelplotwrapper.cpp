#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "parallelplotwrapper.h"
#include "../LinePlots/areawrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

void c_parallelplot(double* x, size_t x_row, size_t x_col) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    parallelplot(X);
}

void c_parallelplot_color(double* x, size_t x_row, size_t x_col, double* color, size_t col_size) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    vector<double> col(color, color + col_size);
    parallelplot(X, col);
}

#ifdef __cplusplus
};
#endif
