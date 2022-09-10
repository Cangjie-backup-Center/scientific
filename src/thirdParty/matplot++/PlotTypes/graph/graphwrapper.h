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

#ifdef __cplusplus
}
#endif

#endif
