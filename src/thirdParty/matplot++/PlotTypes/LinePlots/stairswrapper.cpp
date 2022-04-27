#include <matplot/matplot.h>
#include "stairswrapper.h"
#include "lineplotwrapper.h"
#include "areawrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

void c_stairs(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stairs(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
}

//TODO: how to get a array of handles in cangjie
void c_stairs_ys(double* y, size_t row, size_t col, char* line_spec) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    stairs(vec_y, str_line_spec);
}

void c_stairs_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    stairs(vec_x, vec_y, str_line_spec);
}

void c_stairs_xs_ys(double* x, double* y, size_t row, size_t col, char* line_spec) {
    auto vec_x = p_tensor_to_vec(x, row, col);
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    stairs(vec_x, vec_y, str_line_spec);
}

void c_figure() {
    figure();
}

#ifdef __cplusplus
}
#endif