#ifndef _GEOPLOT_WRAPPER_H
#define _GEOPLOT_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_geoplot_empty();

class matplot::line* c_geoplot(double* latitude, size_t x_len, double* longitude, size_t y_len, char* line_spec);

class matplot::circles* c_geobubble(double* latitude, double* longitude, double* sizes, size_t len);

class matplot::circles* c_geobubble_colors(double* latitude, double* longitude, double* sizes, double* colors, size_t len);

class matplot::line* c_geodensityplot(double* latitude, double* longitude, size_t len);

class matplot::line* c_geoscatter(double* latitude, double* longitude, double* sizes, double* colors, size_t len);

void c_geolimits(double latitude_min, double latitude_max, double longitude_min, double longitude_max);

#ifdef __cplusplus
}
#endif

#endif
