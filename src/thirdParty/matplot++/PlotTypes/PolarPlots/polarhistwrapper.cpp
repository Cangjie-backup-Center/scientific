#include <matplot/matplot.h>
#include "../DataDistribution/histwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::histogram* c_polarhistogram(double* theta, size_t theta_len, size_t nbins) {
    vector<double> vec_theta(theta, theta + theta_len);
    auto handle = polarhistogram(vec_theta, nbins);
    histogram_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif