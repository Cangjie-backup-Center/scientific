#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "plotmatrixwrapper.h"
#include "../LinePlots/areawrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

void c_plotmatrix(double* x, size_t x_row, size_t x_col, 
                double* y, size_t y_row, size_t y_col, char* line_spec) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    auto Y = p_tensor_to_vec(y, y_row, y_col);
    string_view str_line_spec(line_spec);
    plotmatrix(X, Y, str_line_spec);
}

void c_heatmap(double* x, size_t x_row, size_t x_col) {
    auto data = p_tensor_to_vec(x, x_row, x_col);
    heatmap(data);
}

#ifdef __cplusplus
};
#endif
