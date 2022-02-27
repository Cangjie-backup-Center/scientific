package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

foreign func c_stairs(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): Unit
foreign func c_stairs_ys(y: Int64, row: Int64, col: Int64, line_spec: CString): Unit
foreign func c_stairs_x_ys(x: Int64, x_len: Int64, y: Int64, row: Int64, col: Int64, line_spec: CString): Unit
foreign func c_stairs_xs_ys(x: Int64, y: Int64, row: Int64, col: Int64, line_spec: CString): Unit
foreign func c_figure(): Unit

external func stairs(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = "") {
    if (x.isVector() && y.isVector()) {
        let size = x.getSize()
        unsafe { c_stairs(x.ptr, size, y.ptr, size, CString(line_spec))}
    } else if (x.isVector() && y.isMatrix()) {
        let size = x.getSize()
        let row = y.getRows()
        let col = y.getCols()
        unsafe { c_stairs_x_ys(x.ptr, size, y.ptr, row, col, CString(line_spec)) }
    } else if (x.isMatrix() && y.isMatrix()) {
        let row = x.getRows()
        let col = x.getCols()
        unsafe { c_stairs_xs_ys(x.ptr, y.ptr, row, col, CString(line_spec))}
    } else {
        throw IllegalArgumentException("inputs are illegal.")
    }
}

external func stairs(y: Tensor<Float64>, line_spec!:String = "") {
    if (!y.isMatrix()) {
        throw IllegalArgumentException("input must be a matrix.")
    }
    let row = y.getRows()
    let col = y.getCols()
    unsafe { c_stairs_ys(y.ptr, row, col, CString(line_spec)) }
}

external func figure() {
    unsafe { c_figure() }
}

external func testStairs1() {
    let x = linspace(Float64(0.0), Float64(4.0) * PI64, num: 40)
    let y0 = x.apply({x: Float64 => 0.5 * cos(x)})
    let y1 = x.apply({x: Float64 => 2.0 * cos(x)})
    let y = Tensor<Float64>(2, 40)
    y[0] = y0
    y[1] = y1

    figure()
    stairs(y)
    save("./tests/imgs/stairs/stairs_1.svg", "svg")
    clear()
}

external func testStairs2() {
    let x = linspace(Float64(0.0), Float64(4.0) * PI64, num: 40)
    let y = x.apply(sin)

    figure()
    stairs(x, y)
    save("./tests/imgs/stairs/stairs_2.svg", "svg")
    clear()
}

external func testStairs3() {
    let x = linspace(Float64(0.0), Float64(4.0) * PI64, num: 50)
    let y = Tensor<Float64>(2, 50)
    let y0 = x.apply({x: Float64 => 0.5 * cos(x)})
    let y1 = x.apply({x: Float64 => 2.0 * cos(x)})
    y[0] = y0
    y[1] = y1

    figure()
    stairs(x, y)
    save("./tests/imgs/stairs/stairs_3.svg", "svg")
}


external func testStairs4() {
    let x0 = linspace(0.0, 2.0 * PI64)
    let x1 = linspace(0.0, PI64)
    let X = Tensor<Float64>(2, 100)
    X[0] = x0
    X[1] = x1

    let y0 = x0.apply({x: Float64 => sin(5.0 * x)})
    let y1 = x1.apply({x: Float64 => exp(x) * sin(5.0 * x)})
    let Y = Tensor<Float64>(2,100)
    Y[0] = y0
    Y[1] = y1

    figure()
    stairs(X, Y)
    save("./tests/imgs/stairs/stairs_4.svg", "svg")
}

external func testStairs5() {
    let x = linspace(Float64(0.0), Float64(4.0) * PI64, num: 20)
    let y = x.apply(sin)

    figure()
    stairs(x, y, line_spec: "-.or")
    save("./tests/imgs/stairs/stairs_5.svg", "svg")
}

external func testStairs() {
    testStairs1()
    testStairs2()
    testStairs3()
    testStairs4()
    testStairs5()
}