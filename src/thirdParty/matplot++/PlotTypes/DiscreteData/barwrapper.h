#ifndef _BAR_WRAPPER_H
#define _BAR_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

class matplot::bars* c_bar_y(double* y, size_t len_y);

#ifdef __cplusplus
}
#endif

#endif