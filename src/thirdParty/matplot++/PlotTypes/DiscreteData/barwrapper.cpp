#include <matplot/matplot.h>
#include "barwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::bars_handle> bars_handles;

class matplot::bars* c_bar_y(double* y, size_t len_y) {
    vector<double> vec_y(y, y + len_y);
    auto handle = bar(vec_y);
    bars_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif