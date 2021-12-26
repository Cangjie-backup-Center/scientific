#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "plotwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

void* c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    return (void*) plot(vec_x, vec_y, str_line_spec).get();
}

void c_hold(bool v) { hold(v); }

void c_show() { show(); }

void c_clear() { cla(); }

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

void* c_marker_indices(class matplot::line* line_handle, size_t* marker_indices, size_t m_len) {
    vector<size_t> vec_marker_indices(marker_indices, marker_indices + m_len);
    return (void*) (&line_handle->marker_indices(vec_marker_indices));
}

void* c_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return (void*) (&line_handle->color(str_c));
}

void* c_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return (void*) (&line_handle->color({r, g, b}));
}

void* c_line_width(class matplot::line* line_handle, float line_width) {
    return (void*) (&line_handle->line_width(line_width));
}

void* c_marker_size(class matplot::line* line_handle, float marker_size) {
    return (void*) (&line_handle->marker_size(marker_size));
}

void* c_marker_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return (void*) (&line_handle->marker_color(str_c));
}

void* c_marker_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return (void*) (&line_handle->marker_color({r, g, b}));
}

void* c_marker_face_color_str(class matplot::line* line_handle, char* c) {
    string_view str_c(c);
    return (void*) (&line_handle->marker_face_color(str_c));
}

void* c_marker_face_color_rgb(class matplot::line* line_handle, float r, float g, float b) {
    return (void*) (&line_handle->marker_face_color({r, g, b}));
}

bool c_save(char* filename, char* format) {
    return save(string(filename), string(format));
}

#ifdef __cplusplus
};
#endif
