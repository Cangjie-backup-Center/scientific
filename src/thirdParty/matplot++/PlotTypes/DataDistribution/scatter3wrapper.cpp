#include <matplot/matplot.h>
#include "scatterwrapper.h"
#include "../LinePlots/lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter3(double* x, size_t x_len, double* y, size_t y_len, 
                                double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = scatter3(vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_scatter3_with_size(double* x, double* y, double* z, double* sz,
                                        size_t len, char* line_spec) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_z(z, z + len);
    vector<double> vec_sz(sz, sz + len);
    string_view str_line_spec(line_spec);
    auto handle = scatter3(vec_x, vec_y, vec_z, vec_sz, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

// class matplot::line* c_scatter_with_size_and_color(double* x, double* y, double* sz, double* color, size_t len) {
//     vector<double> vec_x(x, x + len);
//     vector<double> vec_y(y, y + len);
//     vector<double> vec_sz(sz, sz + len);
//     vector<double> vec_color(color, color + len);
//     auto handle = scatter(vec_x, vec_y, vec_sz, vec_color);
//     line_handles.push_back(handle);
//     return handle.get();
// }

// class matplot::line* c_scatter_with_Size_and_color(double* x, double* y, double sz, double* color, size_t len) {
//     vector<double> vec_x(x, x + len);
//     vector<double> vec_y(y, y + len);
//     vector<double> vec_color(color, color + len);
//     auto handle = scatter(vec_x, vec_y, sz, vec_color);
//     line_handles.push_back(handle);
//     return handle.get();
// }

// class matplot::line* c_scatter_with_Size(double* x, double* y, double sz, size_t len) {
//     vector<double> vec_x(x, x + len);
//     vector<double> vec_y(y, y + len);
//     auto handle = scatter(vec_x, vec_y, sz);
//     line_handles.push_back(handle);
//     return handle.get();
// }

// class matplot::line* c_axes_scatter(matplot::axes_type* axes, double* x, size_t x_len, double* y, size_t y_len) {
//     vector<double> vec_x(x, x + x_len);
//     vector<double> vec_y(y, y + y_len);
//     auto handle = scatter(find_handle(axes), vec_x, vec_y);
//     line_handles.push_back(handle);
//     return handle.get();
// }

#ifdef __cplusplus
};
#endif