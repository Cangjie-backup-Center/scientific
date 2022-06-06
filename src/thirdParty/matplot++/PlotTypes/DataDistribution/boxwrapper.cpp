#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "boxwrapper.h"
#include "../LinePlots/areawrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<box_chart_handle> box_chart_handles;

class matplot::box_chart* c_boxplot(double* x, size_t x_len) {
    vector<double> vec_x(x, x + x_len);
    auto handle = boxplot(vec_x);
    box_chart_handles.push_back(handle);
    return handle.get();
}

class matplot::box_chart* c_boxplot_2d(double* x, size_t row, size_t col) {
    auto vec = p_tensor_to_vec(x, row, col);
    auto handle = boxplot(vec);
    box_chart_handles.push_back(handle);
    return handle.get();
}

class matplot::box_chart* c_boxplot_str(double* data, char** groups, size_t len) {
    vector<double> vec_data(data, data + len);
    vector<string> vec_groups;
    for (size_t i = 0; i < len; i++) {
        vec_groups.push_back(string(groups[i]));
    }
    auto handle = boxplot(vec_data, vec_groups);
    box_chart_handles.push_back(handle);
    return handle.get();
}

class matplot::box_chart* c_box_style(class matplot::box_chart* handle, char* style) {
    string_view box_style_str(style);
    box_chart::box_style_option style_option;
    if (box_style_str == "outline") {
        style_option = box_chart::box_style_option::outline;
    } else if (box_style_str == "filled") {
        style_option = box_chart::box_style_option::filled;
    } else if (box_style_str == "violin") {
        style_option = box_chart::box_style_option::violin;
    } else {
        printf("Error in c_box_style: unknown style.\n");
    }
    return &handle->box_style(style_option);
}

#ifdef __cplusplus
};
#endif
