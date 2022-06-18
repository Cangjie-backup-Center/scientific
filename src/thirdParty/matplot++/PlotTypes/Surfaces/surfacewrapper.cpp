#include <matplot/matplot.h>
#include "surfacewrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::surface_handle> surface_handles;

class matplot::axis_type* c_colorbar() {
    return &colorbar();
}

void c_colormap(float r, float g, float b) {
    colormap({{r, g, b}});
}

class matplot::surface* c_surf(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = surf(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_surf_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = surf(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_surfc(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = surfc(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_surfc_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = surfc(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_face_alpha(class matplot::surface* s, float face_alpha) {
    return &s->face_alpha(face_alpha);
}

class matplot::surface* c_edge_color(class matplot::surface* s, char* c) {
    return &s->edge_color(c);
}

class matplot::surface* c_edge_color_f4(class matplot::surface* s, float r, float g, float b, float a) {
    return &s->edge_color({r, g, b, a});
}

class matplot::surface* c_lighting(class matplot::surface* s, bool lighting) {
    return &s->lighting(lighting);
}

class matplot::surface* c_palette_map_at_surface(class matplot::surface* s, bool b) {
    return &s->palette_map_at_surface(b);
}

class matplot::surface* c_contour_base(class matplot::surface* s, bool b) {
    return &s->contour_base(b);
}

class matplot::surface* c_hidden_3d(class matplot::surface* s, bool b) {
    return &s->hidden_3d(b);
}

class matplot::line_spec* c_contour_line_spec(class matplot::surface* s) {
    return &s->contour_line_spec();
}

class matplot::line_spec* c_line_spec_color(class matplot::line_spec* line_spec, char* c) {
    line_spec->color(c);
}

class matplot::surface* c_mesh(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = mesh(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_mesh_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = mesh(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_meshc(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = meshc(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_meshc_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = meshc(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_meshz(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = meshz(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_meshz_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = meshz(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_waterfall(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = waterfall(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_waterfall_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = waterfall(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_fence(double* X, double* Y, double* Z, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = fence(vec_x, vec_y, vec_z);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_fence_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<double> vec_c(C, C + row);
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = fence(vec_x, vec_y, vec_z, vec_c);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_ribbon(double* X, double* Y, double* Z, size_t row, size_t col, double width) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    auto handle = ribbon(vec_x, vec_y, vec_z, vec_c, width);
    surface_handles.push_back(handle);
    return handle.get();
}

class matplot::surface* c_ribbon_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col, double width) {
    vector<vector<double>> vec_x;
    vector<vector<double>> vec_y;
    vector<vector<double>> vec_z;
    vector<vector<double>> vec_c;
    copy_matrix(X, row, col, &vec_x);
    copy_matrix(Y, row, col, &vec_y);
    copy_matrix(Z, row, col, &vec_z);
    copy_matrix(C, row, col, &vec_c);
    auto handle = ribbon(vec_x, vec_y, vec_z, vec_c, width);
    surface_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif
