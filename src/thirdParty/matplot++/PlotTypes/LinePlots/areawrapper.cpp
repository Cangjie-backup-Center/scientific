#include <matplot/matplot.h>
#include "../DataDistribution/scatterwrapper.h"
#include "lineplotwrapper.h"
#include "areawrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

vector<vector<double>> p_to_vec(double* p, int row, int col) {
    vector<vector<double>> vec_y{};
    for (int i = 0; i < row; i ++) {
        auto p_next = p + col;
        vector<double> temp(p, p_next);
        vec_y.push_back(temp);
        p = p_next;
    }
    return vec_y;
}

// The element in Tensor Matrix is stored by colomns.
vector<vector<double>> p_tensor_to_vec(double* p, int row, int col) {
    vector<vector<double>> vec_y(row, vector<double>(col, 0));
    for(int j = 0; j < col; j ++) {
        for (int i = 0; i < row; i ++) {
            vec_y[i][j] = *p;
            ++ p;
        }
    }
    return vec_y;
}

class matplot::figure_type* c_gcf() {
    auto f = gcf();
    return f.get();
}

unsigned int c_get_figure_width(matplot::figure_type* f) {
    return f->width();
}

void c_figure_width(matplot::figure_type* f, unsigned int w) {
    f->width(w);
}

void c_x_position(matplot::figure_type* f, unsigned int x) {
    f->x_position(x);
}

void c_y_position(matplot::figure_type* f, unsigned int y) {
    f->y_position(y);
}

//TODO: how to get a array of handles in cangjie
void c_area(double* y, size_t row, size_t col, double base, bool stacked) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    area(vec_y, base, stacked);
}

#ifdef __cplusplus
};
#endif