#include <matplot/matplot.h>
#include "barwrapper.h"
#include "../../common.h"
#include "../LinePlots/lineplotwrapper.h"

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

class matplot::bars* c_axes_bar_ys(class matplot::axes_type* axes, double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    auto handle = bar(find_handle(axes), Y);
    bars_handles.push_back(handle);
    return handle.get();
}

void c_barstacked_ys(double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    barstacked(Y);
}

void c_axes_barstacked_ys(class matplot::axes_type* axes, double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    barstacked(find_handle(axes), Y);
}

void c_barstacked_x_ys(double* x, size_t len, double* y, size_t row, size_t col) {
    auto Y = p_tensor_to_vec(y, row, col);
    vector<double> vec_x(x, x + len);
    barstacked(vec_x, Y);
}

class matplot::bars* c_bar_face_color(class matplot::bars* bars_handle, char* color) {
    return &(bars_handle->face_color(color));
}

class matplot::bars* c_bar_face_color_rgb(class matplot::bars* bars_handle, float r, float g, float b) {
    return &(bars_handle->face_color({r, g, b}));
}

class matplot::bars* c_bar_edge_color_rgb(class matplot::bars* bars_handle, float r, float g, float b) {
    return &(bars_handle->edge_color({r, g, b}));
}

class matplot::bars* c_bar_line_width(class matplot::bars* bars_handle, float width) {
    return &(bars_handle->line_width(width));
}



#ifdef __cplusplus
};
#endif