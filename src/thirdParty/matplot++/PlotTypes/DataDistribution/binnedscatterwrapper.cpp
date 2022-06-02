#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "binnedscatterwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<axes_object_handle> axes_object_handles;

class matplot::axes_object* c_binscatter(double* x, size_t x_len, double* y, size_t y_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    auto handle = binscatter(vec_x, vec_y);
    axes_object_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif
