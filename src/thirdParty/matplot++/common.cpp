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

#ifdef __cplusplus
};
#endif