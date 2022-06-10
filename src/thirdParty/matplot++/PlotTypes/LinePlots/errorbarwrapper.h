#ifndef _ERRORBAR_WRAPPER_H_
#define _ERRORBAR_WRAPPER_H_

#ifdef __cplusplus
extern "C" {
#endif

class matplot::error_bar* c_errorbar(
    double* x, double* y, double* err, size_t len, char* errorbar_type, char* line_spec);

class matplot::error_bar* c_errorbar2(
    double* x, double* y, double* yneg, double* ypos, double* xneg, double* xpos,
    size_t len, char* line_spec);

class matplot::error_bar* c_filled_curve(
    class matplot::error_bar* errorbar_handle, bool filled_curve);

class matplot::error_bar* c_cap_size(
    class matplot::error_bar* errorbar_handle, float cap_size);

#ifdef __cplusplus
};
#endif
#endif
