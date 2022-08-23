#include <matplot/matplot.h>
#include "imagewrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

image_info c_imread(char* filename) {
    vector<vector<vector<unsigned char>>> img = imread(string(filename));
    image_info info;
    info.nchannel = img.size();
    info.row = img[0].size();
    info.col = img[0][0].size();
    size_t size = info.nchannel * info.row * info.col;
    unsigned char* data = (unsigned char*) malloc(sizeof(unsigned char) * size);
    unsigned char* p = data;
    for (size_t i = 0; i < info.col; i++) {
        for (size_t j = 0; j < info.row; j++) {
            for (size_t k = 0; k < info.nchannel; k++) {
                *p = img[k][j][i];
                p++;
            }
        }
    }
    info.data = data;
    return info;
}

void c_imshow(unsigned char* data, size_t nchannel, size_t row, size_t col) {
    vector<vector<vector<unsigned char>>> img(nchannel);
    for (size_t i = 0; i < nchannel; i++) {
        img[i] = vector<vector<unsigned char>>(row);
        for (size_t j = 0; j < row; j++) {
            img[i][j] = vector<unsigned char>(col);
        }
    }
    unsigned char* p = data;
    for (size_t i = 0; i < col; i++) {
        for (size_t j = 0; j < row; j++) {
            for (size_t k = 0; k < nchannel; k++) {
                img[k][j][i] = *p;
                p++;
            }
        }
    }
    imshow(img);
}

void c_imshow_gray(unsigned char* data, size_t row, size_t col) {
    vector<vector<unsigned char>> img(row);
    for (size_t i = 0; i < row; i++) {
        img[i] = vector<unsigned char>(col);
    }
    unsigned char* p = data;
    for (size_t i = 0; i < col; i++) {
        for (size_t j = 0; j < row; j++) {
            img[j][i] = *p;
            p++;
        }
    }
    imshow(img);
}

void c_imshow_file(char* filename) {
    imshow(string(filename));
}

void c_image(double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    image(vec_c);
}

void c_image_v(double* C, size_t row, size_t col, bool scaled_colorbar) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    image(vec_c, scaled_colorbar);
}

void c_image_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    image(x_begin, x_end, y_begin, y_end, vec_c);
}

void c_imagesc(double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    imagesc(vec_c);
}

void c_imagesc_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    image(x_begin, x_end, y_begin, y_end, vec_c);
}

#ifdef __cplusplus
};
#endif
