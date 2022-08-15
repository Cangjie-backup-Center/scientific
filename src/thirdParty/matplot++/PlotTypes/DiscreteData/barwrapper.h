#ifndef _BAR_WRAPPER_H
#define _BAR_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::bars_handle> bars_handles;

class matplot::bars* c_bar_y(double* y, size_t len_y);

class matplot::bars* c_bar_x_y(double* x, double* y, size_t len);

class matplot::bars* c_bar_y_num(double* y, size_t len, double number);

class matplot::bars* c_bar_ys(double* y, size_t row, size_t col);

class matplot::bars* c_bar_x_ys(double* x, size_t len, double* y, size_t row, size_t col);

class matplot::bars* c_axes_bar_ys(class matplot::axes_type* axes, double* y, size_t row, size_t col);

void c_barstacked_ys(double* y, size_t row, size_t col);

void c_axes_barstacked_ys(class matplot::axes_type* axes, double* y, size_t row, size_t col);

void c_barstacked_x_ys(double* x, size_t len, double* y, size_t row, size_t col);

class matplot::bars* c_bar_face_color(class matplot::bars* bars_handle, char* color);

class matplot::bars* c_bar_face_color_rgb(class matplot::bars* bars_handle, float r, float g, float b);

class matplot::bars* c_bar_edge_color_rgb(class matplot::bars* bars_handle, float r, float g, float b);

class matplot::bars* c_bar_line_width(class matplot::bars* bars_handle, float width);

double c_x_end_point(class matplot::bars* bars_handle, size_t cluster_index, size_t index);

void c_text(double* label_x, double* label_y, char** labels, size_t len);

void c_bar_face_colors(class matplot::bars* bars_handle, size_t index, float r, float g, float b, float a);

#ifdef __cplusplus
}
#endif

#endif