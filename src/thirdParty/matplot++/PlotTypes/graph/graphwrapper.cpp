#include <matplot/matplot.h>
#include "graphwrapper.h"
#include "../common.h"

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

void c_edge_labels(class matplot::network* netw, double* weights, size_t len) {
    vector<double> vec_weights(weights, weights + len);
    auto handle = find_network_handle(netw);
    handle->edge_labels(vec_weights);
}

void c_edge_labels_str(class matplot::network* netw, char** edge_labels, size_t len) {
    vector<string> vec_labels(len);
    for (size_t i = 0; i < len; ++i) {
        vec_labels[i] = string(edge_labels[i]);
    }
    auto handle = find_network_handle(netw);
    handle->edge_labels(vec_labels);
}

void c_node_labels(class matplot::network* netw, char** node_labels, size_t len) {
    vector<string> vec_labels(len);
    for (size_t i = 0; i < len; ++i) {
        vec_labels[i] = string(node_labels[i]);
    }
    auto handle = find_network_handle(netw);
    handle->node_labels(vec_labels);
}

void c_x_data(class matplot::network* netw, double* x_data, size_t len) {
    vector<double> vec_x_data(x_data, x_data + len);
    auto handle = find_network_handle(netw);
    handle->x_data(vec_x_data);
}

void c_y_data(class matplot::network* netw, double* y_data, size_t len) {
    vector<double> vec_y_data(y_data, y_data + len);
    auto handle = find_network_handle(netw);
    handle->y_data(vec_y_data);
}

void c_z_data(class matplot::network* netw, double* z_data, size_t len) {
    vector<double> vec_z_data(z_data, z_data + len);
    auto handle = find_network_handle(netw);
    handle->z_data(vec_z_data);
}

void c_line_widths(class matplot::network* netw, double* line_widths, size_t len) {
    vector<double> vec_line_widths(line_widths, line_widths + len);
    auto handle = find_network_handle(netw);
    handle->line_widths(vec_line_widths);
}


#ifdef __cplusplus
};
#endif
