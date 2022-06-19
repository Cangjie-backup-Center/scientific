#include "common.h"

using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

void copy_matrix(double* x, size_t row, size_t col, std::vector<std::vector<double>> *a) {
    for (size_t i = 0; i < row; i++) {
        vector<double> row_x(x + i * col, x + (i + 1) * col);
        a->push_back(row_x);
    }
}

// The element in Tensor Matrix is stored by colomns.
vector<vector<double>> p_tensor_to_vec(double* p, int row, int col) {
    vector<vector<double>> vec_y(row, vector<double>(col, 0));
    for(int j = 0; j < col; j ++) {
        for (int i = 0; i < row; i ++) {
            vec_y[i][j] = *p;
            ++ p;
        }
    }
    return vec_y;
}
#ifdef __cplusplus
};
#endif