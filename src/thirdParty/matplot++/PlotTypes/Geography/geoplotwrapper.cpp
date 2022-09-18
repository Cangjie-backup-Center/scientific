#include <matplot/matplot.h>
#include "geoplotwrapper.h"
#include "../LinePlots/lineplotwrapper.h"
#include "../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::circles_handle> circles_handles;

class matplot::line* c_geoplot_empty() {
    auto handle = geoplot();
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_geoplot(double* latitude, size_t x_len, double* longitude, size_t y_len, char* line_spec) {
    vector<double> vec_x(latitude, latitude + x_len);
    vector<double> vec_y(longitude, longitude + y_len);
    string_view str_line_spec(line_spec);
    auto handle = geoplot(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::circles* c_geobubble(double* latitude, double* longitude, double* sizes, size_t len) {
    vector<double> vec_latitude(latitude, latitude + len);
    vector<double> vec_longitude(longitude, longitude + len);
    vector<double> vec_sizes(sizes, sizes + len);
    auto handle = geobubble(vec_latitude, vec_longitude, vec_sizes);
    circles_handles.push_back(handle);
    return handle.get();
}

class matplot::circles* c_geobubble_colors(double* latitude, double* longitude, double* sizes, double* colors, size_t len) {
    vector<double> vec_latitude(latitude, latitude + len);
    vector<double> vec_longitude(longitude, longitude + len);
    vector<double> vec_sizes(sizes, sizes + len);
    vector<double> vec_colors(colors, colors + len);
    auto handle = geobubble(vec_latitude, vec_longitude, vec_sizes, vec_colors);
    circles_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_geodensityplot(double* latitude, double* longitude, size_t len) {
    vector<double> vec_latitude(latitude, latitude + len);
    vector<double> vec_longitude(longitude, longitude + len);
    auto handle = geodensityplot(vec_latitude, vec_longitude);
    line_handles.push_back(handle);
    return handle.get();
}

class matplot::line* c_geoscatter(double* latitude, double* longitude, double* sizes, double* colors, size_t len) {
    vector<double> vec_latitude(latitude, latitude + len);
    vector<double> vec_longitude(longitude, longitude + len);
    vector<double> vec_sizes(sizes, sizes + len);
    vector<double> vec_colors(colors, colors + len);
    auto handle = geoscatter(vec_latitude, vec_longitude, vec_sizes, vec_colors);
    line_handles.push_back(handle);
    return handle.get();
}

void c_geolimits(double latitude_min, double latitude_max, double longitude_min, double longitude_max) {
    geolimits({latitude_min, latitude_max}, {longitude_min, longitude_max});
}

#ifdef __cplusplus
};
#endif
