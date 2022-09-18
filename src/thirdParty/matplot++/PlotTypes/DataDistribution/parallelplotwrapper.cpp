#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "parallelplotwrapper.h"
#include "../common.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<parallel_lines_handle> parallel_lines_handles;

matplot::parallel_lines_handle find_parallel_lines_handle(matplot::parallel_lines* pline) {
    for (auto it = parallel_lines_handles.begin(); it != parallel_lines_handles.end(); it++) {
        if (it->get() == pline) {
            return *it;
        }
    }
    printf("Error in find_parallel_lines_handle: handle not found\n");
    return NULL;
}


class parallel_lines* c_parallelplot(double* x, size_t x_row, size_t x_col) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    auto handle = parallelplot(X);
    parallel_lines_handles.push_back(handle);
    return handle.get();
}

class parallel_lines* c_parallelplot_color(double* x, size_t x_row, size_t x_col, double* color, size_t col_size) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    vector<double> col(color, color + col_size);
    auto handle = parallelplot(X, col);
    parallel_lines_handles.push_back(handle);
    return handle.get();
}

class axis_type** c_parallel_lines_axis(class parallel_lines* pline) {
    auto handle = find_parallel_lines_handle(pline);
    vector<axis_type>* p = &handle->axis();
    axis_type** ptrs = (axis_type**) malloc(sizeof(void*) * p->size());
    for (int i = 0; i < p->size(); i++) {
        ptrs[i] = &(p->at(i));
    }
    return ptrs;
}

class axis_type* c_axis_type_tick_values(class axis_type* axis, double* tick_values, size_t len) {
    vector<double> values(tick_values, tick_values + len);
    return &axis->tick_values(values);
}

class axis_type* c_axis_type_ticklabels(class axis_type* axis, char** ticklabels, size_t len) {
    vector<string> labels(len);
    for (size_t i = 0; i < len; i++) {
        labels[i] = string(ticklabels[i]);
    }
    return &axis->ticklabels(labels);
}

class matplot::axis_type* c_zero_axis(class matplot::axis_type* ptr, bool zero_axis) {
    return  &ptr->zero_axis(zero_axis);
}

class matplot::axis_type* c_axis_limits(class matplot::axis_type* ptr, double start ,double end) {
    return  &ptr->limits({start, end});
}

class matplot::axis_type* c_axis_reverse(class matplot::axis_type* ptr, bool reverse) {
    return  &ptr->reverse(reverse);
}

#ifdef __cplusplus
};
#endif
