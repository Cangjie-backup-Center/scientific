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

class matplot::histogram* c_hist_face_color(class matplot::histogram* hist_handle, char* fc) {
    string_view str_fc(fc);
    return &(hist_handle->face_color(str_fc));
}

class matplot::histogram* c_hist_face_alpha(class matplot::histogram* hist_handle, float alpha) {
    return &(hist_handle->face_alpha(alpha));
}

class matplot::histogram* c_hist_stairs_only(class matplot::histogram* hist_handle, bool v) {
    return &(hist_handle->stairs_only(v));
}

#ifdef __cplusplus
};
#endif