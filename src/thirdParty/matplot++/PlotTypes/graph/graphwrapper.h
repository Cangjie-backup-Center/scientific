#ifndef _GRAPH_WRAPPER_H
#define _GRAPH_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

extern std::vector<matplot::network_handle> network_handles;

matplot::network_handle find_network_handle(matplot::network* netw);

class matplot::network* c_graph(size_t* edges, size_t row, size_t col, char* line_spec);

class matplot::network* c_digraph(size_t* edges, size_t row, size_t col, char* line_spec);

void c_show_labels(class matplot::network* netw, bool b);

void c_edge_labels(class matplot::network* netw, double* weights, size_t len);

void c_edge_labels_str(class matplot::network* netw, char** edge_labels, size_t len);

void c_node_labels(class matplot::network* netw, char** node_labels, size_t len);

void c_x_data(class matplot::network* netw, double* x_data, size_t len);

void c_y_data(class matplot::network* netw, double* y_data, size_t len);

void c_z_data(class matplot::network* netw, double* z_data, size_t len);

void c_line_widths(class matplot::network* netw, double* line_widths, size_t len);

#ifdef __cplusplus
}
#endif

#endif
