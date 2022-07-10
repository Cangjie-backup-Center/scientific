#ifndef _POLARHIST_WRAPPER_H
#define _POLARHIST_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::histogram* c_polarhistogram(double* theta, size_t theta_len, size_t nbins);

class matplot::histogram* c_hist_face_color(class matplot::histogram* hist_handle, char* fc);

class matplot::histogram* c_hist_face_alpha(class matplot::histogram* hist_handle, float alpha);

class matplot::histogram* c_hist_stairs_only(class matplot::histogram* hist_handle, bool v);

#ifdef __cplusplus
}
#endif

#endif