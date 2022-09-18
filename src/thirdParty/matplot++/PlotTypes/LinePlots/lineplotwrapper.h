#ifndef _PLOT_WRAPPER_H_
#define _PLOT_WRAPPER_H_

#include <vector>
#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::line_handle> line_handles;

extern std::vector<matplot::axes_handle> axes_handles;

matplot::axes_handle find_handle(matplot::axes_type* axes);

class matplot::line* c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

class matplot::line* c_fimplicit(double* x, double* y, double *z, size_t row, size_t col, char* line_spec);

void c_hold(bool v);

void c_show();

void c_clear();

class matplot::axes_type* c_subplot(size_t rows, size_t cols, size_t plot_id);

void c_title(char* str);

void c_xlabel(char* str);

void c_ylabel(char* str);

void c_xrange(double start, double end);

void c_yrange(double start, double end);

void c_xticks(double* ticks, size_t len);

void c_xticklabels(char** ticks, size_t len);

void c_yticks(double* ticks, size_t len);

void c_yticklabels(char** ticks, size_t len);

void c_axis(char* str);

void c_view(double azimuth, double elevation);

void c_view_dim(size_t dim);

class matplot::line* c_marker_indices(class matplot::line* line_handle, size_t* marker_indices, size_t m_len);

class matplot::line* c_color_str(class matplot::line* line_handle, char* c);

class matplot::line* c_color_rgb(class matplot::line* line_handle, float r, float g, float b);

class matplot::line* c_color_rgba(class matplot::line* line_handle, float r, float g, float b, float a);

class matplot::line* c_line_width(class matplot::line* line_handle, float line_width);

class matplot::line* c_line_style(class matplot::line* line_handle, char* line_style);

class matplot::line* c_marker_str(class matplot::line* line_handle, char* marker);

class matplot::line* c_marker_size(class matplot::line* line_handle, float marker_size);

class matplot::line* c_marker_color_str(class matplot::line* line_handle, char* c);

class matplot::line* c_marker_color_rgb(class matplot::line* line_handle, float r, float g, float b);

class matplot::line* c_marker_face(class matplot::line* line_handle, bool v);

class matplot::line* c_marker_face_color_str(class matplot::line* line_handle, char* c);

class matplot::line* c_marker_face_color_rgb(class matplot::line* line_handle, float r, float g, float b);

void c_display_name(class matplot::line* line_handle, char* display_name);

bool c_save(char* filename, char* format);

void c_tiledlayout(size_t rows, size_t cols);

class matplot::axes_type* c_nexttile();

class matplot::line* c_axes_plot(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_axes_title(matplot::axes_type* axes, char* str);

void c_axes_xlabel(matplot::axes_type* axes, char* str);

void c_axes_ylabel(matplot::axes_type* axes, char* str);

class matplot::axis_type* c_x_axis(class matplot::axes_type* ptr);

class matplot::axis_type* c_y_axis(class matplot::axes_type* ptr);

void c_legend(bool visible);

float c_get_axes_x_origin(class matplot::axes_type* ptr);

void c_axes_x_origin(class matplot::axes_type* ptr, float x);

void c_axes_color_rgba(class matplot::axes_type* ptr, float r, float g, float b, float a);

void c_axes_color_box_range(class matplot::axes_type* ptr, float cb_min, float cb_max);

float c_get_axes_width(class matplot::axes_type* ptr);

void c_axes_width(class matplot::axes_type* ptr, float w);

#ifdef __cplusplus
};
#endif
#endif