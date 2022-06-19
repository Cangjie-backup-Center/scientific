#include "common.h"

using namespace std;

#ifdef __cplusplus
extern "C" {
#endif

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