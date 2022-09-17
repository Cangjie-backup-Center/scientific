#ifndef _IMAGE_WRAPPER_H
#define _IMAGE_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

struct image_info {
    unsigned char* data;
    size_t nchannel;
    size_t row;
    size_t col;
};

struct image_info c_imread(char* filename);

void c_imshow(unsigned char* data, size_t nchannel, size_t row, size_t col);

void c_imshow_gray(unsigned char* data, size_t row, size_t col);

void c_imshow_file(char* filename);

struct image_info c_imvignette(unsigned char* data, size_t nchannel, size_t row, size_t col);

struct image_info c_imresize(unsigned char* data, size_t nchannel, size_t row, size_t col, double scale, char* interpolation);

class matplot::matrix* c_image(double* C, size_t row, size_t col);

class matplot::matrix* c_image_v(double* C, size_t row, size_t col, bool scaled_colorbar);

class matplot::matrix* c_image_3(double* r, double* g, double* b, size_t row, size_t col);

class matplot::matrix* c_image_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col);

class matplot::matrix* c_imagesc(double* C, size_t row, size_t col);

class matplot::matrix* c_imagesc_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col);

class matplot::matrix* c_matrix_alpha(class matplot::matrix* ptr, double alpha);

#ifdef __cplusplus
}
#endif

#endif
