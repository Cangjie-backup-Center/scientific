#include <matplot/matplot.h>
#include "graphwrapper.h"
#include "../../common.h"

using namespace std;
using namespace matplot;

#ifdef __cplusplus
extern "C" {
#endif

std::vector<matplot::network_handle> network_handles;

matplot::network_handle find_network_handle(matplot::network* netw) {
    for (auto it = network_handles.begin(); it != network_handles.end(); ++it) {
        if (it->get() == netw) {
            return *it;
        }
    }
    printf("Error in find_handle: handle not found\n");
    return NULL;
}

class matplot::network* c_graph(size_t* edges, size_t row, size_t col, char* line_spec) {
    auto vec_edges = p_tensor_to_vec_int(edges, row, col);
    vector<pair<size_t, size_t>> edges_{};
    for (int i = 0; i < vec_edges.size(); ++i) {
        edges_.push_back({vec_edges[i][0], vec_edges[i][1]});
    }
    string_view str_line_spec(line_spec);
    auto handle = graph(edges_, str_line_spec);
    network_handles.push_back(handle);
    return handle.get();
}

class matplot::network* c_digraph(size_t* edges, size_t row, size_t col, char* line_spec) {
    auto vec_edges = p_tensor_to_vec_int(edges, row, col);
    vector<pair<size_t, size_t>> edges_{};
    for (int i = 0; i < vec_edges.size(); ++i) {
        edges_.push_back({vec_edges[i][0], vec_edges[i][1]});
    }
    string_view str_line_spec(line_spec);
    auto handle = digraph(edges_, str_line_spec);
    network_handles.push_back(handle);
    return handle.get();
}

void c_show_labels(class matplot::network* netw, bool b) {
    auto handle = find_network_handle(netw);
    handle->show_labels(b);
}

#ifdef __cplusplus
};
#endif
