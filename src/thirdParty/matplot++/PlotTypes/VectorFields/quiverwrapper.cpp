#include <matplot/matplot.h>
#include "quiverwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

void c_quiver(double* x, double* y, double* u, double* v, size_t rows, size_t cols, double scale, char* line_spec) {
    auto X = p_tensor_to_vec(x, rows, cols);
    auto Y = p_tensor_to_vec(y, rows, cols);
    auto U = p_tensor_to_vec(u, rows, cols);
    auto V = p_tensor_to_vec(v, rows, cols);

    string_view str_line_spec(line_spec);
    quiver(X, Y, U, V, scale, str_line_spec);
}

void c_feather(double* u, double* v, size_t len) {
    vector<double> vec_u(u, u + len);
    vector<double> vec_v(v, v + len);

    feather(vec_u, vec_v);
}

#ifdef __cplusplus
};
#endif