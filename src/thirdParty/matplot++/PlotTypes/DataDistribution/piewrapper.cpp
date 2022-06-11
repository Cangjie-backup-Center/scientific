#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "piewrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

void c_pie_ex(double* x, double* explode, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_ex(explode, explode + len);
    pie(vec_x, vec_ex);
}

void c_pie_ex_label(double* x, double* explode, char** labels, size_t len) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_ex(explode, explode + len);
    vector<string> vec_labels;
    for (size_t i = 0; i < len; i++) {
        vec_labels.push_back(string(labels[i]));
    }
    pie(vec_x, vec_ex, vec_labels);
}

#ifdef __cplusplus
};
#endif
