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

class matplot::line* c_scatter3_with_size_color(
        double* x, double* y, double* z, double* sz, double* color, size_t len, char* line_spec) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_z(z, z + len);
    vector<double> vec_sz(sz, sz + len);
    vector<double> vec_color(color, color + len);
    string_view str_line_spec(line_spec);
    auto handle = scatter3(vec_x, vec_y, vec_z, vec_sz, vec_color, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif