#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "lineplotwrapper.h"
#include "../common.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::line_handle> line_handles;

std::vector<matplot::axes_handle> axes_handles;

matplot::axes_handle find_handle(matplot::axes_type* axes) {
    for (auto it = axes_handles.begin(); it != axes_handles.end(); it++) {
        if (it->get() == axes) {
            return *it;
        }
    }
    printf("Error in find_handle: handle not found\n");
    return NULL;
}

class matplot::line* c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = plot(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_fimplicit(double* x, double* y, double* z, size_t row, size_t col, char* line_spec) {
    vector<vector<double>> vec_x = p_tensor_to_vec(x, row, col);
    vector<vector<double>> vec_y = p_tensor_to_vec(y, row, col);
    vector<vector<double>> vec_z = p_tensor_to_vec(z, row, col);
    auto c = contourc(vec_x, vec_y, vec_z, vector<double>{0.});
    if (!c.empty()) {
        auto handle = plot(c[0].first, c[0].second, line_spec);
        line_handles.push_back(handle);
        return handle.get();
    } else {
        auto handle = plot(vector_1d{0.}, vector_1d{0.}, line_spec);
        line_handles.push_back(handle);
        return handle.get();
    }
}

void c_hold(bool v) { hold(v); }

void c_show() { show(); }

void c_clear() { cla(); }

class matplot::axes_type* c_subplot(size_t rows, size_t cols, size_t plot_id) {
    auto handle = subplot(rows, cols, plot_id);
    axes_handles.push_back(handle);
    return handle.get();
}

void c_title(char* str) {
    string_view s_str(str);
    title(s_str);
}

void c_xlabel(char* str) {
    string_view s_str(str);
    xlabel(s_str);
}

void c_ylabel(char* str) {
    string_view s_str(str);
    ylabel(s_str);
}

void c_xrange(double start, double end) {
    xrange({start, end});
}

void c_yrange(double start, double end) {
    yrange({start, end});
}

void c_xticks(double* ticks, size_t len) {
    vector<double> vec_ticks(ticks, ticks + len);
    xticks(vec_ticks);
}

void c_xticklabels(char** ticks, size_t len) {
    vector<string> vec_ticks(len);
    for (size_t i = 0; i < len; ++i) {
        vec_ticks[i] = string(ticks[i]);
    }
    xticklabels(vec_ticks);
}

void c_yticks(double* ticks, size_t len) {
    vector<double> vec_ticks(ticks, ticks + len);
    yticks(vec_ticks);
}

void c_yticklabels(char** ticks, size_t len) {
    vector<string> vec_ticks(len);
    for (size_t i = 0; i < len; ++i) {
        vec_ticks[i] = string(ticks[i]);
    }
    yticklabels(vec_ticks);
}

void c_axis(char* str) {
    string_view s_str(str);
    if (s_str == "equal")
        axis(matplot::equal);
    else if (s_str == "tight")
        axis(matplot::tight);
    else if (s_str == "square")
        axis(matplot::square);
    else {
        printf("Error in c_axis: unknown axis type.\n");
    }
}

void c_view(double azimuth, double elevation) {
    view(azimuth, elevation);
}

void c_view_dim(size_t dim) {
    view(dim);
}

class matplot::line* c_marker_indices(class matplot::line* line_handle, size_t* marker_indices, size_t m_len) {
    vector<size_t> vec_marker_indices(marker_indices, marker_indices + m_len);
    return &line_handle->marker_indices(vec_marker_indices);
}

class matplot::line* c_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return &line_handle->color(str_c);
}

class matplot::line* c_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return &line_handle->color({r, g, b});
}

class matplot::line* c_color_rgba(class matplot::line* line_handle, float r, float g, float b, float a) {
    return &line_handle->color({r, g, b, a});
}

class matplot::line* c_line_width(class matplot::line* line_handle, float line_width) {
    return &line_handle->line_width(line_width);
}

class matplot::line* c_line_style(class matplot::line* line_handle, char* line_style) {
    string_view str_style(line_style);
    return &line_handle->line_style(str_style);
}

class matplot::line* c_marker_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    if (str_c == "none")
        return &line_handle->marker(line_spec::marker_style::none);
    else if (str_c == "plus_sign")
        return &line_handle->marker(line_spec::marker_style::plus_sign);
    else if (str_c == "circle")
        return &line_handle->marker(line_spec::marker_style::circle);
    else if (str_c == "asterisk")
        return &line_handle->marker(line_spec::marker_style::asterisk);
    else if (str_c == "point")
        return &line_handle->marker(line_spec::marker_style::point);
    else if (str_c == "cross")
        return &line_handle->marker(line_spec::marker_style::cross);
    else if (str_c == "square")
        return &line_handle->marker(line_spec::marker_style::square);
    else if (str_c == "diamond")
        return &line_handle->marker(line_spec::marker_style::diamond);
    else if (str_c == "upward_pointing_triangle")
        return &line_handle->marker(line_spec::marker_style::upward_pointing_triangle);
    else if (str_c == "downward_pointing_triangle")
        return &line_handle->marker(line_spec::marker_style::downward_pointing_triangle);
    else if (str_c == "right_pointing_triangle")
        return &line_handle->marker(line_spec::marker_style::right_pointing_triangle);
    else if (str_c == "left_pointing_triangle")
        return &line_handle->marker(line_spec::marker_style::left_pointing_triangle);
    else if (str_c == "pentagram")
        return &line_handle->marker(line_spec::marker_style::pentagram);
    else if (str_c == "hexagram")
        return &line_handle->marker(line_spec::marker_style::hexagram);
    else
        return &line_handle->marker(str_c);
}

class matplot::line* c_marker_size(class matplot::line* line_handle, float marker_size) {
    return &line_handle->marker_size(marker_size);
}

class matplot::line* c_marker_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return &line_handle->marker_color(str_c);
}

class matplot::line* c_marker_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return &line_handle->marker_color({r, g, b});
}

class matplot::line* c_marker_face_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return &line_handle->marker_face_color(str_c);
}

class matplot::line* c_marker_face_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return &line_handle->marker_face_color({r, g, b});
}

class matplot::line* c_marker_face(class matplot::line* line_handle, bool v) {
    return &line_handle->marker_face(v);
}

void c_display_name(class matplot::line* line_handle, char* display_name) {
    line_handle->display_name(string_view(display_name));
}

bool c_save(char* filename, char* format) {
    return save(string(filename), string(format));
}

void c_tiledlayout(size_t rows, size_t cols) {
    tiledlayout(rows, cols);
}

class matplot::axes_type* c_nexttile() {
    auto handle = nexttile();
    axes_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_axes_plot(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = plot(find_handle(axes), vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_axes_title(matplot::axes_type* axes, char* str) {
    string_view s_str(str);
    title(find_handle(axes), s_str);
}

void c_axes_xlabel(matplot::axes_type* axes, char* str) {
    string_view s_str(str);
    xlabel(find_handle(axes), s_str);
}

void c_axes_ylabel(matplot::axes_type* axes, char* str) {
    string_view s_str(str);
    ylabel(find_handle(axes), s_str);
}

class matplot::axis_type* c_x_axis(class matplot::axes_type* ptr) {
    return &(ptr->x_axis());
}

class matplot::axis_type* c_y_axis(class matplot::axes_type* ptr) {
    return &(ptr->y_axis());
}

class matplot::axis_type* c_r_axis(class matplot::axes_type* ptr) {
    return &(ptr->r_axis());
}

void c_legend(bool visible) {
    legend(visible);
}

float c_get_axes_x_origin(class matplot::axes_type* ptr) {
    return ptr->x_origin();
}

void c_axes_x_origin(class matplot::axes_type* ptr, float x) {
    ptr->x_origin(x);
}

void c_axes_color_rgba(class matplot::axes_type* ptr, float r, float g, float b, float a) {
    ptr->color({r, g, b, a});
}

void c_axes_color_box_range(class matplot::axes_type* ptr, float cb_min, float cb_max) {
    ptr->color_box_range(cb_min, cb_max);
}

float c_get_axes_width(class matplot::axes_type* ptr) {
    return ptr->width();
}

void c_axes_width(class matplot::axes_type* ptr, float w) {
    ptr->width(w);
}

#ifdef __cplusplus
};
#endif
