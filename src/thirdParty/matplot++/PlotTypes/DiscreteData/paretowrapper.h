#ifndef _PARETO_WRAPPER_H_
#define _PARETO_WRAPPER_H_

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto(double* y, size_t y_len, char** names, size_t names_len, double p_threshold, size_t item_threshold);

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y(double* y, size_t y_len);

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y_name(double* y, size_t y_len, char** names, size_t names_len);

std::pair<class matplot::bars*, class matplot::line*>*
c_pareto_y_name_p(double* y, size_t y_len, char** names, size_t names_len, double p_threshold);

#ifdef __cplusplus
}
#endif

#endif