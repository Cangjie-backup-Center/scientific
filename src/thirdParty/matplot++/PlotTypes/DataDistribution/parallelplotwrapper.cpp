#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "parallelplotwrapper.h"
#include "../LinePlots/areawrapper.h"
#include "binnedscatterwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<vector<axis_type>> axis_store;

class parallel_lines* c_parallelplot(double* x, size_t x_row, size_t x_col) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    auto handle = parallelplot(X);
    axes_object_handles.push_back(handle);
    return handle.get();
}

class parallel_lines* c_parallelplot_color(double* x, size_t x_row, size_t x_col, double* color, size_t col_size) {
    auto X = p_tensor_to_vec(x, x_row, x_col);
    vector<double> col(color, color + col_size);
    auto handle = parallelplot(X, col);
    axes_object_handles.push_back(handle);
    return handle.get();
}

class axis_type** c_parallel_lines_axis(class parallel_lines* pline) {
    axis_store.push_back(pline->axis());
    int pos = axis_store.size() - 1;
    axis_type** ptrs = (axis_type**) malloc(sizeof(void*) * axis_store[pos].size());
    for (int i = 0; i < axis_store[pos].size(); i++) {
        ptrs[i] = &axis_store[pos][i];
        printf("%d: %p\n", i, ptrs[i]);
    }
    return ptrs;
}

class axis_type* c_axis_type_tick_values(class axis_type* axis, double* tick_values, size_t len) {
    printf("tick_values on %p\n", axis);
    vector<double> values(tick_values, tick_values + len);
    return &axis->tick_values(values);
}

class axis_type* c_axis_type_ticklabels(class axis_type* axis, char** ticklabels, size_t len) {
    printf("ticklabels on %p\n", axis);
    vector<string> labels(len);
    for (size_t i = 0; i < len; i++) {
        labels[i] = string(ticklabels[i]);
    }
    return &axis->ticklabels(labels);
}

#ifdef __cplusplus
};
#endif
