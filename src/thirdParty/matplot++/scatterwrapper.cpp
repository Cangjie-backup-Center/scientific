#include <matplot/matplot.h>
#include <cmath>
#include "scatterwrapper.h"
#include "lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter(double* x, size_t x_len, double* y, size_t y_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    auto handle = scatter(vec_x, vec_y);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_scatter_with_size(double* x, size_t x_len, double* y, size_t y_len, double* sz, size_t sz_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_sz(sz, sz + sz_len);
    auto handle = scatter(vec_x, vec_y, vec_sz);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_scatter_with_size_and_color(double* x, double* y, double* sz, double* color, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_sz(sz, sz + len);
    vector<double> vec_color(color, color + len);
    auto handle = scatter(vec_x, vec_y, vec_sz, vec_color);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_scatter_with_Size_and_color(double* x, double* y, double sz, double* color, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_color(color, color + len);
    auto handle = scatter(vec_x, vec_y, sz, vec_color);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_scatter_with_Size(double* x, double* y, double sz, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    auto handle = scatter(vec_x, vec_y, sz);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_axes_scatter(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    auto handle = scatter(find_handle(axes), vec_x, vec_y);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif