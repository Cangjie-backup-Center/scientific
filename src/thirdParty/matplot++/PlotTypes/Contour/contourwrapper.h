#ifndef _CONTOUR_WRAPPER_H
#define _CONTOUR_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::contours_handle> coutours_handles;

/* Contour */
class matplot::contours* c_contour(
    double* x, double* y, double* z, size_t row, size_t col, char* line_spec);

class matplot::contours* c_contour_nlevels(
    double* x, double* y, double* z, size_t row, size_t col,
    size_t n_levels, char* line_spec);

class matplot::contours* c_contour_levels(
    double* x, double* y, double* z, size_t row, size_t col,
    double* levels, size_t n_levels, char* line_spec);

/* Filled contour */
class matplot::contours* c_contourf(
    double* x, double* y, double* z, size_t row, size_t col, char* line_spec);

class matplot::contours* c_contourf_nlevels(
    double* x, double* y, double* z, size_t row, size_t col,
    size_t n_levels, char* line_spec);

class matplot::contours* c_contourf_levels(
    double* x, double* y, double* z, size_t row, size_t col,
    double* levels, size_t n_levels, char* line_spec);

/* Other functions on contour objects */
class matplot::contours* c_contour_text(class matplot::contours* contour, bool b);
class matplot::contours* c_contour_line_width(class matplot::contours* contour, float width);
class matplot::contours* c_contour_font_size(class matplot::contours* contour, float font_size);
class matplot::contours* c_contour_font_color(class matplot::contours* contour, char* color);
class matplot::contours* c_contour_font_weight(class matplot::contours* contour, char* weight);

#ifdef __cplusplus
}
#endif

#endif
