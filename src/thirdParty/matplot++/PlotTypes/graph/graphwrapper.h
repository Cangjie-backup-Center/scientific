#ifndef _GRAPH_WRAPPER_H
#define _GRAPH_WRAPPER_H

typedef unsigned long size_t;

#ifdef __cplusplus
extern "C" {
#endif

void c_graph(size_t* edges, size_t row, size_t col);

void c_digraph(size_t* edges, size_t row, size_t col);

#ifdef __cplusplus
}
#endif

#endif
