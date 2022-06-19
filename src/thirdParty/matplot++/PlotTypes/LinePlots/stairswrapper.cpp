#include <matplot/matplot.h>
#include "stairswrapper.h"
#include "lineplotwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::stair* c_stairs_y(double* y, size_t y_len, char* line_spec) {
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stairs(vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::stair* c_stairs(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stairs(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::stair* c_axes_stairs(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stairs(find_handle(axes), vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::stair** c_stairs_ys(double* y, size_t row, size_t col, char* line_spec) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    auto handles = stairs(vec_y, str_line_spec);
    matplot::stair** ptrs = (matplot::stair**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

class matplot::stair** c_stairs_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    auto handles = stairs(vec_x, vec_y, str_line_spec);
    matplot::stair** ptrs = (matplot::stair**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

class matplot::stair** c_stairs_xs_ys(double* x, double* y, size_t row, size_t col, char* line_spec) {
    auto vec_x = p_tensor_to_vec(x, row, col);
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    auto handles = stairs(vec_x, vec_y, str_line_spec);
    matplot::stair** ptrs = (matplot::stair**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

class matplot::stair* c_stair_style(matplot::stair* stair, char* c_style) {
    string_view str_style(c_style);
    enum stair::stair_style style;
    if (str_style == "trace_x_first")
        style = stair::stair_style::trace_x_first;
    else if (str_style == "trace_y_first")
        style = stair::stair_style::trace_y_first;
    else if (str_style == "histogram")
        style = stair::stair_style::histogram;
    else if (str_style == "fill")
        style = stair::stair_style::fill;
    else {
        printf("Error in c_stair_style: unknown stair style.\n");
    }
    return &stair->stair_style(style);
}

void c_figure() {
    figure();
}

#ifdef __cplusplus
}
#endif