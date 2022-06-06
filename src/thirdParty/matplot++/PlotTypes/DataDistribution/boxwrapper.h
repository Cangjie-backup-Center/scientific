#ifndef _HIST_WRAPPER_H_
#define _HIST_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::box_chart* c_boxplot(double* x, size_t x_len);

class matplot::box_chart* c_boxplot_2d(double* x, size_t row, size_t col);

class matplot::box_chart* c_boxplot_str(double* data, char** groups, size_t len);

class matplot::box_chart* c_box_style(class matplot::box_chart* handle, char* style);

#ifdef __cplusplus
};
#endif
#endif
