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

class matplot::histogram* c_hist(double* x, size_t x_len, char* binning_algorithm, char* normalization) {
    vector<double> vec_x(x, x + x_len);
    string_view str_algorithm(binning_algorithm);
    string_view str_normalization(normalization);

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
        printf("Error in c_hist: unknown normalization.\n");
    }

    auto handle = hist(vec_x, binning_alg, norm);
    histogram_handles.push_back(handle);
    return handle.get();
}

class matplot::histogram* c_hist_n_bins(double* x, size_t x_len, size_t n_bins) {
    vector<double> vec_x(x, x + x_len);
    auto handle = hist(vec_x, n_bins);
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


#ifdef __cplusplus
};
#endif
