#include <matplot/matplot.h>
#include "graphwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

void c_graph(size_t* edges, size_t row, size_t col) {
    auto vec_edges = p_tensor_to_vec_int(edges, row, col);
    vector<pair<size_t, size_t>> edges_{};
    for (int i = 0; i < vec_edges.size(); ++i) {
        edges_.push_back({vec_edges[i][0], vec_edges[i][1]});
    }
    graph(edges_);
}

void c_digraph(size_t* edges, size_t row, size_t col) {
    auto vec_edges = p_tensor_to_vec_int(edges, row, col);
    vector<pair<size_t, size_t>> edges_{};
    for (int i = 0; i < vec_edges.size(); ++i) {
        edges_.push_back({vec_edges[i][0], vec_edges[i][1]});
    }
    digraph(edges_);
}

#ifdef __cplusplus
};
#endif
