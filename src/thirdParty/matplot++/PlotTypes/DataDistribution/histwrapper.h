#ifndef _HIST_WRAPPER_H_
#define _HIST_WRAPPER_H_

#include <stdbool.h>
#include <vector>
typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::histogram_handle> histogram_handles;

class matplot::histogram* c_hist(double* x, size_t x_len, char* binning_algorithm, char* normalization);

class matplot::histogram* c_hist_n_bins(double* x, size_t x_len, size_t n_bins);

class matplot::histogram* c_hist_edges(double* x, size_t x_len, double* edges, size_t edges_len);

class matplot::histogram* c_hist_categories(char** cats, size_t cats_len);

size_t c_hist_get_num_bins(class matplot::histogram* ptr);

void c_hist_get_values(class matplot::histogram* ptr, double* vals);

void c_hist_get_bin_edges(class matplot::histogram* ptr, double* edges);

class matplot::histogram* c_hist_face_color(class matplot::histogram* ptr, char* fc);

class matplot::histogram* c_hist_face_color_c4(class matplot::histogram* ptr, float r, float g, float b, float a);

class matplot::histogram* c_hist_edge_color(class matplot::histogram* ptr, char* fc);

class matplot::histogram* c_hist_face_alpha(class matplot::histogram* ptr, float alpha);

class matplot::histogram* c_hist_stairs_only(class matplot::histogram* ptr, bool v);

class matplot::histogram* c_hist_set_num_bins(class matplot::histogram* ptr, size_t n_bins);

class matplot::histogram* c_hist_set_bin_width(class matplot::histogram* ptr, double width);

class matplot::histogram* c_hist_set_bar_width(class matplot::histogram* ptr, float width);

class matplot::histogram* c_hist_set_bin_edges(class matplot::histogram* ptr, double* edges, size_t num_edges);

class matplot::histogram* c_hist_set_normalization(class matplot::histogram* ptr, char* normalization);


#ifdef __cplusplus
};
#endif
#endif
