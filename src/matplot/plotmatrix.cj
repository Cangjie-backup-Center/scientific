package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.empty
import linear.linspace

foreign func c_plotmatrix(
    x: CPointer<Float64>, x_row: Int64, x_col: Int64,
    y: CPointer<Float64>, y_row: Int64, y_col: Int64, line_spec: CString): Unit

foreign func c_plotmatrix_x(
    x: CPointer<Float64>, x_row: Int64, x_col: Int64,line_spec: CString): Unit

public func plotmatrix(x: Matrix<Float64>, y: Matrix<Float64>, line_spec!:String = "") {
    let x_row = x.getRows()
    let x_col = x.getCols()
    let y_row = y.getRows()
    let y_col = y.getCols()
    unsafe { c_plotmatrix(x.ptr, x_row, x_col, y.ptr, y_row, y_col, CString(line_spec)) }
}

public func plotmatrix(x: Matrix<Float64>, line_spec!:String = "") {
    let x_row = x.getRows()
    let x_col = x.getCols()
    unsafe { c_plotmatrix_x(x.ptr, x_row, x_col, CString(line_spec)) }
}

public func printMatrix(M: Matrix<Float64>) {
    let row = M.getRows()
    let col = M.getCols()
    for (i in 0..row) {
        for (j in 0..col) {
            print(M[i,j])
            print(" ")
        }
        print("\n")
    }
}

public func testPlotMatrix1() {
    var m: Random = Random(1)

    let X = empty<Float64>(3, 50)
    X[0] = randn(m, 50, 0.0, 1.0)
    X[1] = randn(m, 50, 0.0, 1.0)
    X[2] = randn(m, 50, 0.0, 1.0)

    let Y = empty<Float64>(3, 50)
    Y[0] = linspace(1.0, 50.0, num:50)
    Y[1] = linspace(51.0, 100.0, num:50)
    Y[2] = linspace(101.0, 150.0, num:50)

    plotmatrix(X, Y)

    save("./tests/imgs/plot_matrix/plot_matrix_1.png", "png")
    clear()
}

public func testPlotMatrix2() {
    var m: Random = Random(1)

    let X = empty<Float64>(3, 200)
    X[0] = randn(m, 200, 0.0, 1.0)
    X[1] = randn(m, 200, 0.0, 1.0)
    X[2] = randn(m, 200, 0.0, 1.0)

    plotmatrix(X)

    save("./tests/imgs/plot_matrix/plot_matrix_2.png", "png")
    clear()
}

public func testPlotMatrix3() {
    var m: Random = Random(1)

    let X = empty<Float64>(3, 200)
    X[0] = randn(m, 200, 0.0, 1.0)
    X[1] = randn(m, 200, 0.0, 1.0)
    X[2] = randn(m, 200, 0.0, 1.0)

    plotmatrix(X, line_spec: "*r")

    save("./tests/imgs/plot_matrix/plot_matrix_3.png", "png")
    clear()
}


public func testPlotMatrix() {
    print("  + testPlotMatrix\n")
    testPlotMatrix1()
    testPlotMatrix2()
    testPlotMatrix3()
}
