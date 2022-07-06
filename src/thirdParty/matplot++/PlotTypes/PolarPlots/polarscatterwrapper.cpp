#include <matplot/matplot.h>
#include "../LinePlots/lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_polarscatter(double* theta, size_t theta_len, double* rho, size_t rho_len, char* line_spec) {
    vector<double> vec_theta(theta, theta + theta_len);
    vector<double> vec_rho(rho, rho + rho_len);
    string_view str_line_spec(line_spec);
    auto handle = polarscatter(vec_theta, vec_rho, line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_polarscatter_sz(double* theta, size_t theta_len, double* rho, size_t rho_len, double sz, char* line_spec) {
    vector<double> vec_theta(theta, theta + theta_len);
    vector<double> vec_rho(rho, rho + rho_len);
    string_view str_line_spec(line_spec);
    auto handle = polarscatter(vec_theta, vec_rho, sz, line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_polarscatter_SZ_COL(double* theta, double* rho, double* sz, double* color, size_t len, char* line_spec) {
    vector<double> vec_theta(theta, theta + len);
    vector<double> vec_rho(rho, rho + len);
    vector<double> vec_sz(sz, sz + len);
    vector<double> vec_color(color, color + len);

    string_view str_line_spec(line_spec);
    auto handle = polarscatter(vec_theta, vec_rho, vec_sz, vec_color, line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif