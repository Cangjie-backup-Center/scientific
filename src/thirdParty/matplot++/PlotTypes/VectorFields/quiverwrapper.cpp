#include <matplot/matplot.h>
#include "quiverwrapper.h"
#include "../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

vector<vectors_handle> vectors_handles;

class matplot::vectors* c_quiver(double* x, double* y, double* u, double* v, size_t rows, size_t cols, double scale, char* line_spec) {
    auto X = p_tensor_to_vec(x, rows, cols);
    auto Y = p_tensor_to_vec(y, rows, cols);
    auto U = p_tensor_to_vec(u, rows, cols);
    auto V = p_tensor_to_vec(v, rows, cols);

    string_view str_line_spec(line_spec);
    auto handle = quiver(X, Y, U, V, scale, str_line_spec);
    vectors_handles.push_back(handle);
    return handle.get();
}

class matplot::vectors* c_quiver_m(double* x, double* y, double* u, double* v, double* m, size_t rows, size_t cols, double scale, char* line_spec) {
    auto X = p_tensor_to_vec(x, rows, cols);
    auto Y = p_tensor_to_vec(y, rows, cols);
    auto U = p_tensor_to_vec(u, rows, cols);
    auto V = p_tensor_to_vec(v, rows, cols);
    auto M = p_tensor_to_vec(m, rows, cols);

    string_view str_line_spec(line_spec);
    auto handle = quiver(X, Y, U, V, M, scale, str_line_spec);
    vectors_handles.push_back(handle);
    return handle.get();
}

class matplot::vectors* c_quiver_3d(
        double* z, double* u, double* v, double* w, size_t rows, size_t cols,
        double scale, char* line_spec) {
    auto Z = p_tensor_to_vec(z, rows, cols);
    auto U = p_tensor_to_vec(u, rows, cols);
    auto V = p_tensor_to_vec(v, rows, cols);
    auto W = p_tensor_to_vec(w, rows, cols);

    string_view str_line_spec(line_spec);
    auto handle = quiver3(Z, U, V, W, scale, str_line_spec);
    vectors_handles.push_back(handle);
    return handle.get();
}

class matplot::vectors* c_quiver_3d_m(
        double* x, double* y, double* z, double* u, double* v, double* w, double* c,
        size_t len, double scale, char* line_spec) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_z(z, z + len);
    vector<double> vec_u(u, u + len);
    vector<double> vec_v(v, v + len);
    vector<double> vec_w(w, w + len);
    vector<double> vec_c(c, c + len);

    string_view str_line_spec(line_spec);
    auto handle = quiver3(vec_x, vec_y, vec_z, vec_u, vec_v, vec_w, vec_c, scale, line_spec);
    vectors_handles.push_back(handle);
    return handle.get();
}

class matplot::vectors* c_feather(double* u, double* v, size_t len) {
    vector<double> vec_u(u, u + len);
    vector<double> vec_v(v, v + len);

    auto handle = feather(vec_u, vec_v);
    vectors_handles.push_back(handle);
    return handle.get();
}

class matplot::vectors* c_vectors_normalize(class matplot::vectors* ptr, bool b) {
    return &ptr->normalize(b);
}

class matplot::vectors* c_vectors_line_width(class matplot::vectors* ptr, float width) {
    return &ptr->line_width(width);
}

#ifdef __cplusplus
};
#endif
