#include <matplot/matplot.h>
#include "../DataDistribution/scatterwrapper.h"
#include "lineplotwrapper.h"
#include "areawrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif
class matplot::figure_type* c_gcf() {
    auto f = gcf();
    return f.get();
}

void c_figure_draw(matplot::figure_type* f) {
    f->draw();
}

unsigned int c_get_figure_width(matplot::figure_type* f) {
    return f->width();
}

void c_figure_width(matplot::figure_type* f, unsigned int w) {
    f->width(w);
}

unsigned int c_get_figure_height(matplot::figure_type* f) {
    return f->height();
}

void c_figure_height(matplot::figure_type* f, unsigned int h) {
    f->height(h);
}

void c_x_position(matplot::figure_type* f, unsigned int x) {
    f->x_position(x);
}

void c_y_position(matplot::figure_type* f, unsigned int y) {
    f->y_position(y);
}

void c_figure_quiet_mode(matplot::figure_type* f, bool b) {
    f->quiet_mode(b);
}

matplot::filled_area** c_area(double* y, size_t row, size_t col, double base, bool stacked) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    auto handles = area(vec_y, base, stacked);
    matplot::filled_area** ptrs = (matplot::filled_area**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

matplot::filled_area* c_face_color(matplot::filled_area* area, float r, float g, float b, float a) {
    return &area->face_color({r, g, b, a});
}

#ifdef __cplusplus
};
#endif