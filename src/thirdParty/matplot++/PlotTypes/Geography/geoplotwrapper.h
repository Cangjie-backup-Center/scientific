#ifndef _GEOPLOT_WRAPPER_H
#define _GEOPLOT_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::line* c_geoplot(double* latitude, size_t x_len, double* longitude, size_t y_len, char* line_spec);

#ifdef __cplusplus
}
#endif

#endif
