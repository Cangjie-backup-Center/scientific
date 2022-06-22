#include <matplot/matplot.h>
#include "barwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::bars_handle> bars_handles;

class matplot::bars* c_bar_y(double* y, size_t len_y) {
    vector<double> vec_y(y, y + len_y);
    auto handle = bar(vec_y);
    bars_handles.push_back(handle);
    return handle.get();
}

class matplot::bars* c_bar_x_y(double* x, double* y, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    auto handle = bar(vec_x, vec_y);
    bars_handles.push_back(handle);
    return handle.get();
}

class matplot::bars* c_bar_y_num(double* y, size_t len, double number) {
    vector<double> vec_y(y, y + len);
    auto handle = bar(vec_y, number);
    bars_handles.push_back(handle);
    return handle.get();
}

class matplot::bars* c_bar_ys(double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    auto handle = bar(Y);
    bars_handles.push_back(handle);
    return handle.get();
}

void c_barstacked_ys(double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    barstacked(Y);
}

void c_barstacked_x_ys(double* x, size_t len, double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    vector<double> vec_x(x, x + len);
    barstacked(vec_x, Y);
}

#ifdef __cplusplus
};
#endif