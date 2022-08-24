package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix

foreign func c_graph(edges: CPointer<Int64>, row: Int64, col: Int64): Unit
foreign func c_digraph(edges: CPointer<Int64>, row: Int64, col: Int64): Unit

public func graph(edges: Matrix<Int64>) {
    if (edges.getCols() != 2) {
        throw IllegalArgumentException("graph: input must be a matrix with 2 columns.")
    }
    unsafe { c_graph(edges.ptr, edges.getRows(), edges.getCols()) }
}

public func digraph(edges: Matrix<Int64>) {
    if (edges.getCols() != 2) {
        throw IllegalArgumentException("graph: input must be a matrix with 2 columns.")
    }
    unsafe { c_digraph(edges.ptr, edges.getRows(), edges.getCols()) }
}

public func testGraph1() {
    let edge = matrix<Int64>(
        [[0, 0],
         [1, 0],
         [1, 2],
         [2, 0],
         [3, 1]])
    graph(edge)
    save("./tests/imgs/graph/graph1.svg", "svg")
    clear()
}

public func testGraph() {
    testGraph1()
}