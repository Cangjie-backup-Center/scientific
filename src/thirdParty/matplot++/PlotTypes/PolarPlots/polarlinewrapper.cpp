#include <matplot/matplot.h>
#include "../LinePlots/lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_polarplot(double* theta, size_t theta_len, double* rho, size_t rho_len, char* line_spec) {
    vector<double> vec_theta(theta, theta + theta_len);
    vector<double> vec_rho(rho, rho + rho_len);
    string_view str_line_spec(line_spec);
    auto handle = polarplot(vec_theta, vec_rho, line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_polarplot_rho(double* rho, size_t rho_len, char* line_spec) {
    vector<double> vec_rho(rho, rho + rho_len);
    string_view str_line_spec(line_spec);
    auto handle = polarplot(vec_rho, line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_compass(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    compass(vec_x, vec_y, str_line_spec);
}

void c_ezpolar(char* func) {
    string_view str_f(func);
    ezpolar(str_f);
}

#ifdef __cplusplus
};
#endif