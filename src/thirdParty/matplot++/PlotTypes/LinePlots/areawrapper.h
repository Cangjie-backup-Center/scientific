#ifndef _AREA_WRAPPER_H
#define _AREA_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::figure_type* c_gcf();

void c_figure_draw(matplot::figure_type* f);

unsigned int c_get_figure_width(matplot::figure_type* f);

void c_figure_width(matplot::figure_type* f, unsigned int w);

unsigned int c_get_figure_height(matplot::figure_type* f);

void c_figure_height(matplot::figure_type* f, unsigned int h);

void c_x_position(matplot::figure_type* f, unsigned int x);

void c_y_position(matplot::figure_type* f, unsigned int y);

class matplot::filled_area** c_area(double* y, size_t row, size_t col, double base, bool stacked);

matplot::filled_area* c_face_color(matplot::filled_area* area, float r, float g, float b, float a);

#ifdef __cplusplus
}
#endif

#endif