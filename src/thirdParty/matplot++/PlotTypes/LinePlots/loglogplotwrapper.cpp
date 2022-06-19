#include <matplot/matplot.h>
#include "loglogplotwrapper.h"
#include "lineplotwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_loglog(double* x, size_t x_len, double* y, size_t y_len, char* line_spec) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = loglog(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_loglog_2(double* x1, double* y1, size_t len_1, double* x2, double* y2, size_t len_2, char* line_spec) {
    vector<double> vec_x1(x1, x1 + len_1);
    vector<double> vec_y1(y1, y1 + len_1);
    vector<double> vec_x2(x2, x2 + len_2);
    vector<double> vec_y2(y2, y2 + len_2);
    string_view str_line_spec(line_spec);
    loglog(vec_x1, vec_y1, vec_x2, vec_y2, str_line_spec);
}

class matplot::line* c_loglog_1(double* y, size_t y_len, char* line_spec) {
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = loglog(vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_loglog_2d(double* y, size_t row, size_t col, char* line_spec) {
    auto vec_y = p_tensor_to_vec(y, row, col);
    string_view str_line_spec(line_spec);
    loglog(vec_y, str_line_spec);
}

class matplot::line* c_axes_loglog(matplot::axes_type* axes, double* x, size_t x_len,
                                    double* y, size_t y_len, char* line_spec)
{
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_line_spec(line_spec);
    auto handle = loglog(find_handle(axes), vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_axis_range(double x_start, double x_end, double y_start, double y_end) {
    axis({x_start, x_end, y_start, y_end});
}

#ifdef __cplusplus
};
#endif