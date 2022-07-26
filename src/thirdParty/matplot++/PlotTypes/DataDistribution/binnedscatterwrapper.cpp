#include <iostream>
#include <matplot/matplot.h>
#include <cmath>
#include "binnedscatterwrapper.h"

using namespace matplot;
using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

vector<axes_object_handle> axes_object_handles;

class matplot::axes_object* c_binscatter(double* x, size_t x_len, double* y, size_t y_len) {
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    auto handle = binscatter(vec_x, vec_y);
    axes_object_handles.push_back(handle);
    return handle.get();
}

class matplot::axes_object* c_binscatter_algo_style(double* x, size_t x_len, double* y, size_t y_len,
                                                    char* binning_algorithm, char* binscatter_style, 
                                                    char* normalization)
{
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_algorithm(binning_algorithm);
    string_view str_style(binscatter_style);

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
        printf("Error in c_binscatter: unknown binning algorithm.\n");
    }
    
    enum bin_scatter_style b_s_style;
    if (str_style == "automatic")
        b_s_style = bin_scatter_style::automatic;
    else if (str_style == "point_size")
        b_s_style = bin_scatter_style::point_size;
    else if (str_style == "point_alpha")
        b_s_style = bin_scatter_style::point_alpha;
    else if (str_style == "point_colormap")
        b_s_style = bin_scatter_style::point_colormap;
    else if (str_style == "jitter")
        b_s_style = bin_scatter_style::jitter;
    else if (str_style == "heatmap")
        b_s_style = bin_scatter_style::heatmap;
    else {
        printf("Error in c_binscatter: unknown bin scatter style.\n");
    }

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
        printf("Error in c_hist: unknown normalization.\n");
    }

    auto handle = binscatter(vec_x, vec_y, binning_alg, b_s_style, norm);
    axes_object_handles.push_back(handle);
    return handle.get();
}

class matplot::axes_object* c_binscatter_bins_style(double* x, size_t x_len, double* y, size_t y_len,
                                                    size_t nbins_x, size_t nbins_y,
                                                    char* binscatter_style, char* normalization)
{
    vector<double> vec_x(x, x + x_len);
    vector<double> vec_y(y, y + y_len);
    string_view str_style(binscatter_style);
    
    enum bin_scatter_style b_s_style;
    if (str_style == "automatic")
        b_s_style = bin_scatter_style::automatic;
    else if (str_style == "point_size")
        b_s_style = bin_scatter_style::point_size;
    else if (str_style == "point_alpha")
        b_s_style = bin_scatter_style::point_alpha;
    else if (str_style == "point_colormap")
        b_s_style = bin_scatter_style::point_colormap;
    else if (str_style == "jitter")
        b_s_style = bin_scatter_style::jitter;
    else if (str_style == "heatmap")
        b_s_style = bin_scatter_style::heatmap;
    else {
        printf("Error in c_binscatter: unknown bin scatter style.\n");
    }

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
        printf("Error in c_hist: unknown normalization.\n");
    }

    auto handle = binscatter(vec_x, vec_y, nbins_x, nbins_y, b_s_style, norm);
    axes_object_handles.push_back(handle);
    return handle.get();
}
                                                    
// void c_colormap(matplot::axes_type* axes) {
//     colormap(gca(), palette::parula());
// }                                            

#ifdef __cplusplus
};
#endif
