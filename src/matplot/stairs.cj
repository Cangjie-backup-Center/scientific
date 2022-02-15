package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

foreign func c_stairs(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_stairs_ys(y: Int64, row: Int64, col: Int64, line_spec: CString): Unit
foreign func c_stairs_x_ys(x: Int64, x_len: Int64, y: Int64, row: Int64, col: Int64, line_spec: CString): Unit
foreign func c_figure(): Unit

// 如果y有可能是一维，也可能是二维，两种情况下的函数返回值不一样，该怎么区分？
external func stairs(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!(x.isVector() && y.isVector() && x.getSize() == y.getSize())) {
        throw IllegalArgumentException("stairs: input are not vectors of the same size.")
    }
    let size = x.getSize()
    let handle = unsafe { c_stairs(x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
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

// external func testStairs1() {
//     let x = linspace(0.0, 4.0 * PI64, num: 40)
//     let y0 = x.apply({x: Float64 => 0.5 * cos(x)})
//     let y1 = x.apply({x: Float64 => 2.0 * cos(x)})
//     let y = Tensor<Float64>(2, 40)
//     y[0] = y0
//     y[1] = y1

//     figure()
//     staris(y)
//     save("./tests/imgs/stairs/stairs_1.svg", "svg")
//     clear()
// }

external func testStairs() {
    // testStairs1()
}