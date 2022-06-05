package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.linspace

foreign func c_plotmatrix(
    x: CPointer<Float64>, x_row: Int64, x_col: Int64,
    y: CPointer<Float64>, y_row: Int64, y_col: Int64, line_spec: CString): Unit

public func plotmatrix(x: Matrix<Float64>, y: Matrix<Float64>, line_spec!:String = "") {
    let x_row = x.getRows()
    let x_col = x.getCols()
    let y_row = y.getRows()
    let y_col = y.getCols()
    unsafe { c_plotmatrix(x.ptr, x_row, x_col, y.ptr, y_row, y_col, CString(line_spec)) }
}

public func printMatrix(M: Matrix<Float64>) {
    let row = M.getRows()
    let col = M.getCols()
    for (i in 0..row) {
        for (j in 0..col) {
            print(M[(i,j)])
            print(" ")
        }
        print("\n")
    }
}

public func testPlotMatrix1() {
    var m: Random = Random()
    m.setSeed(1)
    let x1 = randn(m, 50, 0.0, 1.0)
    let x2 = randn(m, 50, 0.0, 1.0)
    let x3 = randn(m, 50, 0.0, 1.0)
    
    let y1 = linspace(1.0, 50.0, num:50)
    let y2 = linspace(51.0, 100.0, num:50)
    let y3 = linspace(101.0, 150.0, num:50)

    let X = Matrix<Float64>(3, 50)
    X[0] = x1
    X[1] = x2
    X[2] = x3
    let Y = Matrix<Float64>(3, 50)
    Y[0] = y1
    Y[1] = y2
    Y[2] = y3

    plotmatrix(X, Y)

    save("./tests/imgs/plot_matrix/plot_matrix_1.svg", "svg")
    clear()
}

public func testPlotMatrix() {
    print("  + testPlotMatrix\n")
    testPlotMatrix1()
}
