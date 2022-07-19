#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "plotmatrixwrapper.h"
#include "../../common.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::matrix_handle> matrix_handles;

void c_plotmatrix(double* x, size_t x_row, size_t x_col, 
                double* y, size_t y_row, size_t y_col, char* line_spec) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    auto Y = p_tensor_to_vec(y, y_row, y_col);
    string_view str_line_spec(line_spec);
    plotmatrix(X, Y, str_line_spec);
}

void c_plotmatrix_x(double* x, size_t x_row, size_t x_col, 
                char* line_spec) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    string_view str_line_spec(line_spec);
    plotmatrix(X, str_line_spec);
}


class matplot::matrix* c_heatmap(double* x, size_t x_row, size_t x_col) {
    auto data = p_tensor_to_vec(x, x_row, x_col);
    auto handle = heatmap(data);
    matrix_handles.push_back(handle);
    return handle.get();
}

matplot::matrix_handle find_matrix_handle(matplot::matrix* matrix) {
    for (auto it = matrix_handles.begin(); it != matrix_handles.end(); ++it) {
        if (it->get() == matrix) {
            return *it;
        }
    }
    printf("Error in find_matrix_handle: handle not found\n");
    return NULL;
}

void c_normalization(matplot::matrix* matrix, char* str_color_normalization) {
    auto handle = find_matrix_handle(matrix);

    string_view str_color_normalization_(str_color_normalization);

    matrix::color_normalization color_normalization_;
    if (str_color_normalization_ == "none")
        color_normalization_ = matrix::color_normalization::none;
    else if (str_color_normalization_ == "rows")
        color_normalization_ = matrix::color_normalization::rows;
    else if (str_color_normalization_ == "columns")
        color_normalization_ = matrix::color_normalization::columns;
    else {
        printf("Error in c_normalization: unknown color normalization.\n");
    }

    handle->normalization(color_normalization_);
}

#ifdef __cplusplus
};
#endif
