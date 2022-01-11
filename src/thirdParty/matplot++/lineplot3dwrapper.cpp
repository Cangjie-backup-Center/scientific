#include <matplot/matplot.h>
#include <cmath>
#include "lineplot3dwrapper.h"
#include "lineplotwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_plot3(double* x, size_t x_len, double* y, size_t y_len,
                            double* z, size_t z_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    vector<double> vec_z(z, z + z_len);
    string_view str_line_spec(line_spec);
    auto handle = plot3(vec_x, vec_y, vec_z, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif