#include <matplot/matplot.h>
#include "geoplotwrapper.h"
#include "../LinePlots/lineplotwrapper.h"
#include "../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_geoplot(double* latitude, size_t x_len, double* longitude, size_t y_len, char* line_spec) {
    vector<double> vec_x(latitude, latitude + x_len);
    vector<double> vec_y(longitude, longitude + y_len);
    string_view str_line_spec(line_spec);
    auto handle = geoplot(vec_x, vec_y, str_line_spec);
    line_handles.push_back(handle);
    return handle.get();
}

void c_geolimits(double latitude_min, double latitude_max, double longitude_min, double longitude_max) {
    geolimits({latitude_min, latitude_max}, {longitude_min, longitude_max});
}

#ifdef __cplusplus
};
#endif
