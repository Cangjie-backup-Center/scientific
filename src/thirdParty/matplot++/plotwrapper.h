#ifndef _PLOT_WRAPPER_H__
#define _PLOT_WRAPPER_H_

#include <stdbool.h>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void* c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec);

void c_hold(bool v);

void c_show();

void c_clear();

void c_title(char* str);

void c_xlabel(char* str);

void c_ylabel(char* str);

void c_xrange(double start, double end);

void c_yrange(double start, double end);

void c_xticks(double* ticks, size_t len);

void c_xticklabels(char** ticks, size_t len);

void c_yticks(double* ticks, size_t len);

void c_yticklabels(char** ticks, size_t len);

void* c_marker_indices(class matplot::line* line_handle, size_t* marker_indices, size_t m_len);

void* c_color_str(class matplot::line* line_handle, char* c);

void* c_color_rgb(class matplot::line* line_handle, float r, float g, float b);

void* c_line_width(class matplot::line* line_handle, float line_width);

void* c_marker_size(class matplot::line* line_handle, float marker_size);

void* c_marker_color_str(class matplot::line* line_handle, char* c);

void* c_marker_color_rgb(class matplot::line* line_handle, float r, float g, float b);

void* c_marker_face_color_str(class matplot::line* line_handle, char* c);

void* c_marker_face_color_rgb(class matplot::line* line_handle, float r, float g, float b);

bool c_save(char* filename, char* format);

// struct _keyword_equal_type;
// void _axis(_keyword_equal_type);

#ifdef __cplusplus
};
#endif
#endif