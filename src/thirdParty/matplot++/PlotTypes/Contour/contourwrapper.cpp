#include <matplot/matplot.h>
#include "contourwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::contours_handle> contours_handles;

/* Contours */
class matplot::contours* c_contour(double* x, double* y, double* z, size_t row, size_t col, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    string_view str_line_spec(line_spec);
    auto handle = contour(vec_x, vec_y, vec_z, str_line_spec);
    contours_handles.push_back(handle);
    return handle.get();
}

class matplot::contours* c_contour_nlevels(
    double* x, double* y, double* z, size_t row, size_t col,
    size_t n_levels, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    string_view str_line_spec(line_spec);
    auto handle = contour(vec_x, vec_y, vec_z, n_levels, str_line_spec);
    contours_handles.push_back(handle);
    return handle.get();
}

class matplot::contours* c_contour_levels(
    double* x, double* y, double* z, size_t row, size_t col,
    double* levels, size_t n_levels, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    vector<double> vec_levels(levels, levels + n_levels);
    string_view str_line_spec(line_spec);
    auto handle = contour(vec_x, vec_y, vec_z, vec_levels, str_line_spec, n_levels);
    contours_handles.push_back(handle);
    return handle.get();
}

/* Filled contours */
class matplot::contours* c_contourf(double* x, double* y, double* z, size_t row, size_t col, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    string_view str_line_spec(line_spec);
    auto handle = contourf(vec_x, vec_y, vec_z, str_line_spec);
    contours_handles.push_back(handle);
    return handle.get();
}

class matplot::contours* c_contourf_nlevels(
    double* x, double* y, double* z, size_t row, size_t col,
    size_t n_levels, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    string_view str_line_spec(line_spec);
    auto handle = contourf(vec_x, vec_y, vec_z, n_levels, str_line_spec);
    contours_handles.push_back(handle);
    return handle.get();
}

class matplot::contours* c_contourf_levels(
    double* x, double* y, double* z, size_t row, size_t col,
    double* levels, size_t n_levels, char* line_spec) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(x, row, col, &vec_x);
    copy_matrix(y, row, col, &vec_y);
    copy_matrix(z, row, col, &vec_z);
    vector<double> vec_levels(levels, levels + n_levels);
    string_view str_line_spec(line_spec);
    auto handle = contourf(vec_x, vec_y, vec_z, vec_levels, str_line_spec, n_levels);
    contours_handles.push_back(handle);
    return handle.get();
}

/* Other functions on contour objects */
class matplot::contours* c_contour_text(class matplot::contours* contour, bool b) {
    return &contour->contour_text(b);
}

class matplot::contours* c_contour_line_width(class matplot::contours* contour, float width) {
    return &contour->line_width(width);
}

class matplot::contours* c_contour_font_size(class matplot::contours* contour, float font_size) {
    return &contour->font_size(font_size);
}

class matplot::contours* c_contour_font_color(class matplot::contours* contour, char* color) {
    return &contour->font_color(string_view(color));
}

class matplot::contours* c_contour_font_weight(class matplot::contours* contour, char* weight) {
    return &contour->font_weight(string_view(weight));
}


#ifdef __cplusplus
};
#endif
