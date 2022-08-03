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
foreign func c_axes_bar_ys(axes: CPointer<Unit>, y: CPointer<Float64>, row: Int64, col: Int64): CPointer<Unit>
foreign func c_barstacked_ys(y: CPointer<Float64>, row: Int64, col: Int64): Unit
foreign func c_axes_barstacked_ys(axes: CPointer<Unit>, y: CPointer<Float64>, row: Int64, col: Int64): Unit
foreign func c_barstacked_x_ys(x: CPointer<Float64>, len: Int64, y: CPointer<Float64>, row: Int64, col: Int64): Unit
foreign func c_bar_face_color(bars_handle: CPointer<Unit>, color: CString): CPointer<Unit>
foreign func c_bar_face_color_rgb(bars_handle: CPointer<Unit>, r: Float32, g: Float32, b: Float32): CPointer<Unit>
foreign func c_bar_edge_color_rgb(bars_handle: CPointer<Unit>, r: Float32, g: Float32, b: Float32): CPointer<Unit>
foreign func c_bar_line_width(bars_handle: CPointer<Unit>, width: Float32): CPointer<Unit>

public class Bars {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func face_color(color: String) {
        this.ptr = unsafe { c_bar_face_color(this.ptr, CString(color)) }
        return this
    }

    public func face_color(r: Float32, g: Float32, b: Float32) {
        this.ptr = unsafe { c_bar_face_color_rgb(this.ptr, r, g, b) }
        return this
    }

    public func edge_color(r: Float32, g: Float32, b: Float32) {
        this.ptr = unsafe { c_bar_edge_color_rgb(this.ptr, r, g, b) }
        return this
    }

    public func line_width(width: Float32) {
        this.ptr = unsafe { c_bar_line_width(this.ptr, width) }
        return this
    }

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

public func bar(axes: AxesType, Y: Matrix<Float64>): Bars {
    let handle = unsafe { c_axes_bar_ys(axes.ptr, Y.ptr, Y.getRows(), Y.getCols()) }
    return Bars(handle)
}

public func barstacked(Y: Matrix<Float64>) {
    unsafe { c_barstacked_ys(Y.ptr, Y.getRows(), Y.getCols()) }
}

public func barstacked(axes: AxesType, Y: Matrix<Float64>) {
    unsafe { c_axes_barstacked_ys(axes.ptr, Y.ptr, Y.getRows(), Y.getCols()) }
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

public func testBar7() {
    let y = vector<Float64>([10.0, 21.0, 33.0, 52.0])
    bar(y)
    gca().x_axis().ticklabels(["Small", "Medium", "Large", "Extra Large"])
    
    save("./tests/imgs/bar_plot/bar_7.png", "png")
    clear()
}

// TODO
public func testBar8() {
    

    save("./tests/imgs/bar_plot/bar_8.png", "png")
    clear()
}

public func testBar9() {
    let y = matrix([[1.0, 4.0],
                    [2.0, 5.0],
                    [3.0, 6.0]])

    tiledlayout(2, 1)

    let ax1 = nexttile()
    bar(ax1, y)

    let ax2 = nexttile()
    barstacked(ax2, y)

    save("./tests/imgs/bar_plot/bar_9.png", "png")
    clear()
}

public func testBar10() {
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0,
                            179.0, 203.0, 226.0, 249.0, 281.5])

    bar(y).face_color("r")

    save("./tests/imgs/bar_plot/bar_10.svg", "svg")
    clear()
}

public func testBar11() {
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0,
                            179.0, 203.0, 226.0, 249.0, 281.5])

    bar(y).face_color(0.0, 0.5, 0.5).edge_color(0.0, 0.9, 0.9).line_width(1.5)

    save("./tests/imgs/bar_plot/bar_11.png", "png")
    clear()
}

// TODO
public func testBar12() {
    let y = vector<Float64>([75.0, 91.0, 105.0, 123.5, 131.0, 150.0,
                            179.0, 203.0, 226.0, 249.0, 281.5])

    bar(y).face_color(0.0, 0.5, 0.5).edge_color(0.0, 0.9, 0.9).line_width(1.5)

    save("./tests/imgs/bar_plot/bar_12.png", "png")
    clear()
}

// TODO
public func testBar13() {
    let y = matrix(
        [[10.0, 30.0, 50.0],
        [15.0, 35.0, 55.0],
        [20.0, 40.0, 62.0]])

    let b = bar(y)
    // b.face_color()
    // bar(y).face_color(0.0, 0.5, 0.5).edge_color(0.0, 0.9, 0.9).line_width(1.5)

    save("./tests/imgs/bar_plot/bar_13.png", "png")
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
    testBar7()
    testBar9()
    testBar10()
    testBar11()
    testBar12()
    testBar13()
}
