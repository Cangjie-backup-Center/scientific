package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.linspace
import stats.normal.randn

foreign func c_bar_y(y: CPointer<Float64>, y_len: Int64): CPointer<Unit>
foreign func c_bar_x_y(x: CPointer<Float64>, y: CPointer<Float64>, len: Int64): CPointer<Unit>
foreign func c_bar_y_num(y: CPointer<Float64>, y_len: Int64, numbers: Float64): CPointer<Unit>
foreign func c_bar_ys(y: CPointer<Float64>, row: Int64, col: Int64): CPointer<Unit>
foreign func c_barstacked_ys(y: CPointer<Float64>, row: Int64, col: Int64): Unit
foreign func c_barstacked_x_ys(x: CPointer<Float64>, len: Int64, y: CPointer<Float64>, row: Int64, col: Int64): Unit

public class Bars {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    // public func face_color(color: String) {
    //     this.ptr = unsafe { c_box_style(this.ptr, CString(style.toString())) }
    //     return this
    // }

    // public func face_color(r: Float64, g: Float64, b: Float64) {

    // }

    // public func edge_color(r: Float64, g: Float64, b: Float64) {

    // }

    // public func line_width(width: Float64) {

    // }

}

public func bar(y: Vector<Float64>): Bars {
    let size = y.size()
    let handle = unsafe { c_bar_y(y.ptr, size) }
    return Bars(handle)
}

public func bar(x: Vector<Float64>, y: Vector<Float64>): Bars {
    let size = x.size()
    let handle = unsafe{ c_bar_x_y(x.ptr, y.ptr, size) }
    return Bars(handle)
}

public func bar(y: Vector<Float64>, size: Float64): Bars {
    let handle = unsafe { c_bar_y_num(y.ptr, y.size(), size) }
    return Bars(handle)
}

public func bar(Y: Matrix<Float64>): Bars {
    let handle = unsafe { c_bar_ys(Y.ptr, Y.getRows(), Y.getCols()) }
    return Bars(handle)
}

public func barstacked(Y: Matrix<Float64>) {
    unsafe { c_barstacked_ys(Y.ptr, Y.getRows(), Y.getCols()) }
}

public func barstacked(x: Vector<Float64>, Y: Matrix<Float64>) {
    unsafe { c_barstacked_x_ys(x.ptr, x.size(), Y.ptr, Y.getRows(), Y.getCols()) }
}


public func testBar1() {
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0, 179.0,
                             203.0, 226.0, 249.0, 281.5])
    bar(y)
    save("./tests/imgs/bar_plot/bar_1.svg", "svg")
    clear()
}

public func testBar2() {
    let x = linspace(1900.0, 2000.0, num: 11)
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0, 179.0,
                             203.0, 226.0, 249.0, 281.5])
    bar(x, y)
    save("./tests/imgs/bar_plot/bar_2.svg", "svg")
    clear()
}

public func testBar3() {
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0, 179.0,
                             203.0, 226.0, 249.0, 281.5])
    bar(y, 0.4)
    save("./tests/imgs/bar_plot/bar_3.svg", "svg")
    clear()
}

public func testBar4() {
    let Y = matrix([[2.0, 2.0, 2.0, 2.0],
                    [2.0, 5.0, 8.0, 11.0],
                    [3.0, 6.0, 9.0, 12.0]])
    bar(Y)
    save("./tests/imgs/bar_plot/bar_4.svg", "svg")
    clear()
}

public func testBar5() {
    let Y = matrix([[2.0, 2.0, 2.0, 2.0],
                    [2.0, 5.0, 8.0, 11.0],
                    [3.0, 6.0, 9.0, 12.0]])
    barstacked(Y)
    save("./tests/imgs/bar_plot/bar_5.svg", "svg")
    clear()
}

public func testBar6() {
    let x = vector<Float64>([1980.0, 1990.0, 2000.0])
    let Y = matrix([[15.0, 10.0, -10.0],
                    [20.0, -17.0, 5.0],
                    [-5.0, 21.0, 15.0]])
    barstacked(x, Y)
    save("./tests/imgs/bar_plot/bar_6.png", "png")
    clear()
}

public func testBarPlot() {
    print("  + testBarPlot\n")
    // testBar1()
    // testBar2()
    // testBar3()
    // testBar4()
    testBar5()
    testBar6()
}
