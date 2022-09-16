#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "histwrapper.h"
#include "../LinePlots/lineplotwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::histogram_handle> histogram_handles;

enum histogram::normalization str_to_norm(char* normalization) {
    string_view str_normalization(normalization);

    enum histogram::normalization norm;
    if (str_normalization == "count")
        norm = histogram::normalization::count;
    else if (str_normalization == "count_density")
        norm = histogram::normalization::count_density;
    else if (str_normalization == "cumulative_count")
        norm = histogram::normalization::cummulative_count;
    else if (str_normalization == "probability")
        norm = histogram::normalization::probability;
    else if (str_normalization == "pdf")
        norm = histogram::normalization::pdf;
    else if (str_normalization == "cdf")
        norm = histogram::normalization::cdf;
    else {
        printf("Error in hist: unknown normalization.\n");
    }
    return norm;
}

class matplot::histogram* c_hist(double* x, size_t x_len, char* binning_algorithm, char* normalization) {
    vector<double> vec_x(x, x + x_len);
    string_view str_algorithm(binning_algorithm);

    histogram::binning_algorithm binning_alg;
    if (str_algorithm == "automatic")
        binning_alg = histogram::binning_algorithm::automatic;
    else if (str_algorithm == "scott")
        binning_alg = histogram::binning_algorithm::scott;
    else if (str_algorithm == "fd")
        binning_alg = histogram::binning_algorithm::fd;
    else if (str_algorithm == "integers")
        binning_alg = histogram::binning_algorithm::integers;
    else if (str_algorithm == "sturges")
        binning_alg = histogram::binning_algorithm::sturges;
    else if (str_algorithm == "sqrt")
        binning_alg = histogram::binning_algorithm::sqrt;
    else {
        printf("Error in c_hist: unknown binning algorithm.\n");
    }

    auto handle = hist(vec_x, binning_alg, str_to_norm(normalization));
    histogram_handles.push_back(handle);
    return handle.get();
}

class matplot::histogram* c_hist_n_bins(double* x, size_t x_len, size_t n_bins) {
    vector<double> vec_x(x, x + x_len);
    auto handle = hist(vec_x, n_bins);
    histogram_handles.push_back(handle);
    return handle.get();
}

class matplot::histogram* c_hist_edges(double* x, size_t x_len, double* edges, size_t edges_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_edges(edges, edges + edges_len);
    auto handle = hist(vec_x, vec_edges);
    histogram_handles.push_back(handle);
    return handle.get();
}

class matplot::histogram* c_hist_categories(char** cats, size_t cats_len) {
    vector<string> vec_cats;
    for (size_t i = 0; i < cats_len; i++) {
        vec_cats.push_back(string(cats[i]));
    }
    auto handle = hist(vec_cats);
    histogram_handles.push_back(handle);
    return handle.get();
}

size_t c_hist_get_num_bins(class matplot::histogram* ptr) {
    return ptr->num_bins();
}

void c_hist_get_values(class matplot::histogram* ptr, double* vals) {
    std::vector<double> vec_vals = ptr->values();
    for (int i = 0; i < vec_vals.size(); i++) {
        vals[i] = vec_vals[i];
    }
}

void c_hist_get_bin_edges(class matplot::histogram* ptr, double* edges) {
    std::vector<double> vec_edges = ptr->bin_edges();
    for (int i = 0; i < vec_edges.size(); i++) {
        edges[i] = vec_edges[i];
    }
}

class matplot::histogram* c_hist_face_color(class matplot::histogram* ptr, char* fc) {
    string_view str_fc(fc);
    return &ptr->face_color(str_fc);
}

class matplot::histogram* c_hist_face_color_c4(class matplot::histogram* ptr, float r, float g, float b, float a) {
    return &ptr->face_color({r, g, b, a});
}

class matplot::histogram* c_hist_edge_color(class matplot::histogram* ptr, char* fc) {
    string_view str_fc(fc);
    return &ptr->edge_color(str_fc);
}

class matplot::histogram* c_hist_face_alpha(class matplot::histogram* ptr, float alpha) {
    return &ptr->face_alpha(alpha);
}

class matplot::histogram* c_hist_stairs_only(class matplot::histogram* ptr, bool v) {
    return &ptr->stairs_only(v);
}

class matplot::histogram* c_hist_set_num_bins(class matplot::histogram* ptr, size_t n_bins) {
    return &ptr->num_bins(n_bins);
}

class matplot::histogram* c_hist_set_bin_width(class matplot::histogram* ptr, double width) {
    return &ptr->bin_width(width);
}

class matplot::histogram* c_hist_set_bar_width(class matplot::histogram* ptr, float width) {
    return &ptr->bar_width(width);
}

class matplot::histogram* c_hist_set_bin_edges(class matplot::histogram* ptr, double* edges, size_t edges_len) {
    vector<double> vec_edges(edges, edges + edges_len);
    return &ptr->bin_edges(vec_edges);
}

class matplot::histogram* c_hist_set_normalization(class matplot::histogram* ptr, char* normalization) {
    return &ptr->normalization(str_to_norm(normalization));
}


#ifdef __cplusplus
};
#endif
