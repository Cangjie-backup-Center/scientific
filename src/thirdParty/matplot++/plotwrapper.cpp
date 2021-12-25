#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "plotwrapper.h"

using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

// where to free the memory
double* vec_to_arr(std::vector<double>& vec) {
    double* arr = new double[vec.size()];
    std::copy(vec.begin(), vec.end(), arr);
    return arr;
};

void c_plot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    std::vector<double> vec_x(x, x + x_len);
    std::vector<double> vec_y(y, y + y_len);
    std::string str_line_spec(line_spec);
    plot(vec_x, vec_y, str_line_spec);
}

//a hack to deal with no interaction of string between c an cj
void c_plot_1(double* x, size_t x_len, double* y, size_t y_len) {
    c_plot(x, x_len, y, y_len, "");
}

void c_hold(bool v) { hold(v); }

void c_show() { show(); }

double* c_linspace(double d1, double d2, size_t n) {
    auto res = (linspace(d1, d2, n));
    return vec_to_arr(res);
}

void c_title(char* str) {
    std::string s_str(str);
    title(s_str);
}

void c_xlabel(char* str) {
    std::string s_str(str);
    xlabel(s_str);
}

void c_xticks(double* ticks, size_t len) {
    std::vector<double> vec_ticks(ticks, ticks + len);
    xticks(vec_ticks);
}

void c_xticklabels(char** ticks, size_t len) {
    std::vector<std::string> vec_ticks(len);
    for (size_t i = 0; i < len; ++i) {
        vec_ticks[i] = std::string(ticks[i]);
    }
    xticklabels(vec_ticks);
}

double* c_transform(double* x, size_t x_len, double (*f)(double)) {
    std::vector<double> vec_x(x, x + x_len);
    auto y = transform(vec_x, f);
    return vec_to_arr(y);
}

double c_truncate(double x, double lower_bound, double upper_bound) {
    return truncate(x, lower_bound, upper_bound);
}

#ifdef __cplusplus
};
#endif

