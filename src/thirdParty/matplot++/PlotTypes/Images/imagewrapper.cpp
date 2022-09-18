#include <matplot/matplot.h>
#include "imagewrapper.h"
#include "../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

image_info image_channel_to_info(image_channels_t &img) {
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

image_channels_t image_info_to_channels(unsigned char* data, size_t nchannel, size_t row, size_t col) {
    image_channels_t img(nchannel);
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
    return img;
}

image_info c_imread(char* filename) {
    image_channels_t img = imread(string(filename));
    return image_channel_to_info(img);
}

void c_imshow(unsigned char* data, size_t nchannel, size_t row, size_t col) {
    image_channels_t img = image_info_to_channels(data, nchannel, row, col);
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

struct image_info c_imvignette(unsigned char* data, size_t nchannel, size_t row, size_t col) {
    image_channels_t img = image_info_to_channels(data, nchannel, row, col);
    image_channels_t img2 = imvignette(img);
    return image_channel_to_info(img2);
}

struct image_info c_imresize(unsigned char* data, size_t nchannel, size_t row, size_t col, double scale, char* interpolation) {
    string_view str_interpolation(interpolation);
    enum image_interpolation interp;

    if (str_interpolation == "raw")
        interp = image_interpolation::raw;
    else if (str_interpolation == "additional_space")
        interp = image_interpolation::additional_space;
    else if (str_interpolation == "nearest")
        interp = image_interpolation::nearest;
    else if (str_interpolation == "moving_average")
        interp = image_interpolation::moving_average;
    else if (str_interpolation == "bilinear")
        interp = image_interpolation::bilinear;
    else if (str_interpolation == "grid")
        interp = image_interpolation::grid;
    else if (str_interpolation == "bicubic")
        interp = image_interpolation::bicubic;
    else if (str_interpolation == "lanczos")
        interp = image_interpolation::lanczos;
    else {
        printf("Error: unknown image interpolation.\n");
    }

    image_channels_t img = image_info_to_channels(data, nchannel, row, col);
    image_channels_t img2 = imresize(img, scale, interp);
    return image_channel_to_info(img2);
}

std::vector<matplot::matrix_handle> imatrix_handles;
class matplot::matrix* c_image(double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    auto handle = image(vec_c);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_image_3(double* r, double* g, double* b, size_t row, size_t col) {
    auto vec_r = p_tensor_to_vec(r, row, col);
    auto vec_g = p_tensor_to_vec(g, row, col);
    auto vec_b = p_tensor_to_vec(b, row, col);
    std::tuple<vector_2d, vector_2d, vector_2d> C{vec_r, vec_g, vec_b};
    auto handle = image(C);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_image_v(double* C, size_t row, size_t col, bool scaled_colorbar) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    auto handle = image(vec_c, scaled_colorbar);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_image_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    auto handle = image(x_begin, x_end, y_begin, y_end, vec_c);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_imagesc(double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    auto handle = imagesc(vec_c);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_imagesc_range(double x_begin, double x_end, double y_begin, double y_end, double* C, size_t row, size_t col) {
    auto vec_c = p_tensor_to_vec(C, row, col);
    auto handle = imagesc(x_begin, x_end, y_begin, y_end, vec_c);
    imatrix_handles.push_back(handle);
    return handle.get();
}

class matplot::matrix* c_matrix_alpha(class matplot::matrix* ptr, double alpha) {
    return  &ptr->alpha(alpha);
}
#ifdef __cplusplus
};
#endif
