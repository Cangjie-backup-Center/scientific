#ifndef _SURFACE_WRAPPER_H
#define _SURFACE_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::surface_handle> surface_handles;

class matplot::axis_type* c_colorbar();

void c_colormap(float r, float g, float b);

class matplot::surface* c_surf(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_surf_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

class matplot::surface* c_surfc(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_surfc_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

class matplot::surface* c_face_alpha(class matplot::surface* s, float face_alpha);

class matplot::surface* c_edge_color(class matplot::surface* s, char* c);

class matplot::surface* c_edge_color_f4(class matplot::surface* s, float r, float g, float b, float a);

class matplot::surface* c_lighting(class matplot::surface* s, bool lighting);

class matplot::surface* c_palette_map_at_surface(class matplot::surface* s, bool b);

class matplot::surface* c_hidden_3d(class matplot::surface* s, bool b);

class matplot::surface* c_mesh(double* X, double* Y, double* Z, size_t row, size_t col);

class matplot::surface* c_mesh_color(double* X, double* Y, double* Z, double* C, size_t row, size_t col);

#ifdef __cplusplus
}
#endif

#endif
