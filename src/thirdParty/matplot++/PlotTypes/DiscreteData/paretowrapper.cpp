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

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto(double* y, size_t y_len, char** names, size_t names_len, double p_threshold, size_t item_threshold) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    auto handles = pareto(vec_y, vec_names, p_threshold, item_threshold);
    bars_handles.push_back(handles.first);
    line_handles.push_back(handles.second);
    pair<class matplot::bars*, class matplot::line*>* ptrs = 
        (pair<class matplot::bars*, class matplot::line*>*) malloc(sizeof(void*));
    ptrs->first = handles.first.get();
    ptrs->second = handles.second.get();
    return ptrs;
}

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y(double* y, size_t y_len) {
    vector<double> vec_y(y, y + y_len);
    auto handles = pareto(vec_y);
    bars_handles.push_back(handles.first);
    line_handles.push_back(handles.second);
    pair<class matplot::bars*, class matplot::line*>* ptrs = 
        (pair<class matplot::bars*, class matplot::line*>*) malloc(sizeof(void*));
    ptrs->first = handles.first.get();
    ptrs->second = handles.second.get();
    return ptrs;
}

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y_name(double* y, size_t y_len, char** names, size_t names_len) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    auto handles = pareto(vec_y, vec_names);
    bars_handles.push_back(handles.first);
    line_handles.push_back(handles.second);
    pair<class matplot::bars*, class matplot::line*>* ptrs = 
        (pair<class matplot::bars*, class matplot::line*>*) malloc(sizeof(void*));
    ptrs->first = handles.first.get();
    ptrs->second = handles.second.get();
    return ptrs;
}

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y_name_p(double* y, size_t y_len, char** names, size_t names_len, double p_threshold) {
    vector<double> vec_y(y, y + y_len);
    vector<string> vec_names;
    for (size_t i = 0; i < names_len; ++i) {
        vec_names.emplace_back(string(names[i]));
    }
    auto handles = pareto(vec_y, vec_names, p_threshold);
    bars_handles.push_back(handles.first);
    line_handles.push_back(handles.second);
    pair<class matplot::bars*, class matplot::line*>* ptrs = 
        (pair<class matplot::bars*, class matplot::line*>*) malloc(sizeof(void*));
    ptrs->first = handles.first.get();
    ptrs->second = handles.second.get();
    return ptrs;
}

#ifdef __cplusplus
};
#endif