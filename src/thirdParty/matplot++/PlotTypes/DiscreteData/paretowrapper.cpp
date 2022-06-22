#include <matplot/matplot.h>
#include "paretowrapper.h"
#include "../LinePlots/lineplotwrapper.h"
#include "../LinePlots/areawrapper.h"
#include "../../common.h"
#include "barwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

void c_pareto(double* y, size_t y_len, char** names, size_t names_len, double p_threshold, size_t item_threshold) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    pareto(vec_y, vec_names, p_threshold, item_threshold);
}

void c_pareto_y(double* y, size_t y_len) {
    vector<double> vec_y(y, y + y_len);
    pareto(vec_y);
}

void c_pareto_y_name(double* y, size_t y_len, char** names, size_t names_len) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    pareto(vec_y, vec_names);
}

void c_pareto_y_name_p(double* y, size_t y_len, char** names, size_t names_len, double p_threshold) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    pareto(vec_y, vec_names, p_threshold);
}

#ifdef __cplusplus
};
#endif