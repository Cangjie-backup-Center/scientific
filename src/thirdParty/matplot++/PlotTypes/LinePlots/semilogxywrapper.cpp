#include <matplot/matplot.h>
#include "loglogplotwrapper.h"
#include "lineplotwrapper.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_semilogx(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = semilogx(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_semilogy(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = semilogy(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}


#ifdef __cplusplus
};
#endif