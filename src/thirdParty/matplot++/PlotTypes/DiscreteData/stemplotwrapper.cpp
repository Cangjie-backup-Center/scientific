#include <matplot/matplot.h>
#include "stemplotwrapper.h"
#include "../LinePlots/lineplotwrapper.h"
#include "../LinePlots/areawrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_stemplot(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stem(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line** c_stemplot_ys(double* y, size_t row, size_t col, char* line_spec) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    auto handles = stem(vec_y, str_line_spec);
    class matplot::line** ptrs = (class matplot::line**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

class matplot::line** c_stemplot_x_ys(double* x, size_t x_len, double* y, size_t row, size_t col, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    auto handles = stem(vec_x, vec_y, str_line_spec);
    class matplot::line** ptrs = (class matplot::line**) malloc(sizeof(void*) * handles.size());
    for (int i = 0; i < handles.size(); i++) {
        line_handles.push_back(handles[i]);
        ptrs[i] = handles[i].get();
    }
    return ptrs;
}

class matplot::line* c_axes_stemplot(class matplot::axes_type* axes, double* x, size_t x_len, 
                                    double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = stem(find_handle(axes), vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::axes_type* c_gca() {
    auto handle = gca();
    axes_handles.push_back(handle);
    return handle.get();
}

#ifdef __cplusplus
};
#endif