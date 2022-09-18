#ifndef _QUIVER_WRAPPER_H_
#define _QUIVER_WRAPPER_H_

#ifdef __cplusplus
extern "C" {
#endif

class matplot::vectors* c_quiver(double* x, double* y, double* u, double* v, size_t rows, size_t cols, double scale, char* line_spec);

class matplot::vectors* c_quiver_m(double* x, double* y, double* u, double* v, double* m, size_t rows, size_t cols, double scale, char* line_spec);

class matplot::vectors* c_quiver_3d(double* z, double* u, double* v, double* w, size_t rows, size_t cols, double scale, char* line_spec);

class matplot::vectors* c_quiver_3d_m(double* x, double* y, double* z, double* u, double* v, double* w, double* c, size_t len, double scale, char* line_spec);

class matplot::vectors* c_feather(double* u, double* v, size_t len);

class matplot::vectors* c_vectors_normalize(class matplot::vectors* ptr, bool b);

class matplot::vectors* c_vectors_line_width(class matplot::vectors* ptr, float width);

#ifdef __cplusplus
};
#endif
#endif
