#ifndef _SURFACE_WRAPPER_H
#define _SURFACE_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::surface_handle> surface_handles;

class matplot::axis_type* c_colorbar(bool b);

void c_colormap(float r, float g, float b);

void c_colormap_palette(char* palette_name, size_t param);

/* Surface */
class matplot::surface* c_surf(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_surf_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Surface with contour */
class matplot::surface* c_surfc(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_surfc_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Other functions for surfaces */
class matplot::surface* c_face_alpha(class matplot::surface* s, float face_alpha);

class matplot::surface* c_edge_color(class matplot::surface* s, char* c);

class matplot::surface* c_edge_color_f4(class matplot::surface* s, float r, float g, float b, float a);

class matplot::surface* c_lighting(class matplot::surface* s, bool lighting);

class matplot::surface* c_palette_map_at_surface(class matplot::surface* s, bool b);

class matplot::surface* c_contour_base(class matplot::surface* s, bool b);

class matplot::surface* c_hidden_3d(class matplot::surface* s, bool b);

class matplot::line_spec* c_contour_line_spec(class matplot::surface* s);

/* Functions about line_spec */
void c_line_spec_color(class matplot::line_spec* line_spec, char* c);

/* Mesh */
class matplot::surface* c_mesh(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_mesh_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Mesh with contour */
class matplot::surface* c_meshc(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_meshc_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Mesh with curtain */
class matplot::surface* c_meshz(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_meshz_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Waterfall */
class matplot::surface* c_waterfall(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_waterfall_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Fence */
class matplot::surface* c_fence(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_fence_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

/* Ribbon */
class matplot::surface* c_ribbon(double* X, double* Y, double* Z, size_t row, size_t col, double width);

class matplot::surface* c_ribbon_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col, double width);

#ifdef __cplusplus
}
#endif

#endif
