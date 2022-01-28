#include <matplot/matplot.h>
#include <cmath>
#include "scatterwrapper.h"
#include "lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_scatter(double* x, size_t x_len, double* y, size_t y_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    auto handle = scatter(vec_x, vec_y);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif