#include <matplot/matplot.h>
#include "stemplot3dwrapper.h"
#include "../LinePlots/lineplotwrapper.h"
#include "../LinePlots/areawrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_stemplot3(double* x, size_t x_len, double* y, size_t y_len,
                                double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = stem3(vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_stemplot3_z(double* z, size_t z_len, char* line_spec) {
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = stem3(vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_stemplot3_zs(double* z, size_t row, size_t col, char* line_spec) {
    auto vec_z = p_tensor_to_vec(z, row, col);
    string_view str_line_spec(line_spec);
    auto handle = stem3(vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_axes_stemplot3(class matplot::axes_type* axes, double* x, size_t x_len, 
                                    double* y, size_t y_len, double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = stem3(find_handle(axes), vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif