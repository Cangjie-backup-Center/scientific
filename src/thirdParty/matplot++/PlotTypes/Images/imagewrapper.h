#ifndef _CONTOUR_WRAPPER_H
#define _CONTOUR_WRAPPER_H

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

#ifdef __cplusplus
}
#endif

#endif
