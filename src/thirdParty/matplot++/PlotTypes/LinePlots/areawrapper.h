#ifndef _AREA_WRAPPER_H
#define _AREA_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::figure_type* c_gcf();

unsigned int c_get_figure_width(matplot::figure_type* f);

void c_figure_width(matplot::figure_type* f, unsigned int w);

void c_x_position(matplot::figure_type* f, unsigned int x);

void c_y_position(matplot::figure_type* f, unsigned int y);

void c_area(double* y, size_t row, size_t col, double base, bool stacked);

std::vector<std::vector<double>> p_tensor_to_vec(double* p, int row, int col);

#ifdef __cplusplus
}
#endif

#endif