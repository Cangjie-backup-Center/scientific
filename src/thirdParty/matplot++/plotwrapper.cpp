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

void _plot(double* _x, size_t x_len, double* _y, size_t y_len, char* _line_spec) {
    std::vector<double> x(_x, _x + x_len);
    std::vector<double> y(_y, _y + y_len);
    std::string line_spec(_line_spec);
    plot(x, y, line_spec);
}

//a hack to deal with no interaction of string between c an cj
void _plot_1(double* _x, size_t x_len, double* _y, size_t y_len) {
    _plot(_x, x_len, _y, y_len, "");
}

void _hold(bool _v) { hold(_v); }

void _show() { show(); }

double* _linspace(double _d1, double _d2, size_t _n) {
    auto res = (linspace(_d1, _d2, _n));
    return vec_to_arr(res);
}

void _title(char* _str) {
    std::string str(_str);
    title(str);
}

void _xlabel(char* _str) {
    std::string str(_str);
    xlabel(str);
}

void _xticks(double* _ticks, size_t _len) {
    std::vector<double> ticks(_ticks, _ticks + _len);
    xticks(ticks);
}

void _xticklabels(char** _ticks, size_t _len) {
    std::vector<std::string> ticks(_len);
    for (size_t i = 0; i < _len; ++ i) {
        ticks[i] = std::string(_ticks[i]);
    }
    xticklabels(ticks);
}

double* _transform(double* _x, size_t x_len, double (*_f)(double)) {
    std::vector<double> x(_x, _x + x_len);
    auto y = transform(x, _f);
    return vec_to_arr(y);
}

double _truncate(double _x, double _lower_bound, double _upper_bound) {
    return truncate(_x, _lower_bound, _upper_bound);
}

#ifdef __cplusplus
};
#endif

