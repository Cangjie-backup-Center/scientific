#include <matplot/matplot.h>
#include <cmath>
#include "lineplot3dwrapper.h"
#include "lineplotwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_plot3(double* x, size_t x_len, double* y, size_t y_len,
                            double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = plot3(vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_zlabel(char* str) {
    string_view s_str(str);
    zlabel(s_str);
}

void c_axes_zlabel(matplot::axes_type* axes, char* str) {
    string_view s_str(str);
    zlabel(find_handle(axes), s_str);
}

class matplot::line* c_axes_plot3(matplot::axes_type* axes, double* x, size_t x_len, double* y,
                                size_t y_len, double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = plot3(find_handle(axes), vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_box(bool v) {
    box(v);
}

void c_axes_box(matplot::axes_type* axes, bool v) {
    auto ax = find_handle(axes);
    ax->box(v);
}

void c_grid(bool v) {
    grid(v);
}

void c_axes_grid(matplot::axes_type* axes, bool v) {
    auto ax = find_handle(axes);
    grid(ax, v);
}

#ifdef __cplusplus
};
#endif