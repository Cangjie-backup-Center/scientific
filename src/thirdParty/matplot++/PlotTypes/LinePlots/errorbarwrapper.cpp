#include <matplot/matplot.h>
#include "errorbarwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<error_bar_handle> error_bar_handles;

class error_bar* c_errorbar(double* x, double* y, double* err, size_t len,
                            char* errorbar_type, char* line_spec) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_err(err, err + len);
    string_view str_type(errorbar_type);
    error_bar::type type;
    if (str_type == "vertical")
        type = error_bar::type::vertical;
    else if (str_type == "horizontal")
        type = error_bar::type::horizontal;
    else if (str_type == "both")
        type = error_bar::type::both;
    else {
        printf("Error in c_errorbar: unknown errorbar type.\n");
    }

    string_view str_line_spec(line_spec);
    auto handle = errorbar(vec_x, vec_y, vec_err, type, str_line_spec);
    error_bar_handles.push_back(handle);
    return handle.get();
}

class error_bar* c_errorbar2(double* x, double* y, double* yneg, double* ypos,
                             double* xneg, double* xpos, size_t len, char* line_spec) {
    vector<double> vec_x(x, x + len);
    vector<double> vec_y(y, y + len);
    vector<double> vec_yneg(yneg, yneg + len);
    vector<double> vec_ypos(ypos, ypos + len);
    vector<double> vec_xneg(xneg, xneg + len);
    vector<double> vec_xpos(xpos, xpos + len);
    string_view str_line_spec(line_spec);
    auto handle = errorbar(vec_x, vec_y, vec_yneg, vec_ypos, vec_xneg, vec_xpos, str_line_spec);
    error_bar_handles.push_back(handle);
    return handle.get();
}

class error_bar* c_filled_curve(class error_bar* errorbar_handle, bool filled_curve) {
    return &errorbar_handle->filled_curve(filled_curve);
}

class error_bar* c_cap_size(class error_bar* errorbar_handle, float cap_size) {
    return &errorbar_handle->cap_size(cap_size);
}

#ifdef __cplusplus
};
#endif