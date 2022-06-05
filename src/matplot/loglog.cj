package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.linspace
import linear.logspace

foreign func c_loglog(
    x: CPointer<Float64>, x_len: Int64, y: CPointer<Float64>, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_loglog_1(
    y: CPointer<Float64>, y_len: Int64, line_spec: CString): Unit
foreign func c_loglog_2(
    x1: CPointer<Float64>, y1: CPointer<Float64>, len_1: Int64,
    x2: CPointer<Float64>, y2: CPointer<Float64>, len_2: Int64, line_spec: CString): Unit
foreign func c_loglog_2d(
    y: CPointer<Float64>, row: Int64, col: Int64, line_spec: CString): Unit

foreign func c_axes_loglog(
    axes: CPointer<Unit>, x: CPointer<Float64>, x_len: Int64,
    y: CPointer<Float64>, y_len: Int64, line_spec: CString): CPointer<Unit>

foreign func c_axis_range(
    x_start: Float64, x_end: Float64, y_start: Float64, y_end: Float64): Unit

public func loglog(x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line {
    let size = x.getSize()
    let handle = unsafe { c_loglog(x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func loglog(x1: Vector<Float64>, y1: Vector<Float64>, x2: Vector<Float64>,
                   y2: Vector<Float64>, line_spec!:String = "") {
    let size1 = x1.getSize()
    let size2 = x2.getSize()
    unsafe { c_loglog_2(x1.ptr, y1.ptr, size1, x2.ptr, y2.ptr, size2, CString(line_spec)) }
}

//TODO: how to return many handles?
public func loglog(y: Vector<Float64>, line_spec!:String = "") {
    let size = y.getSize()
    unsafe { c_loglog_1(y.ptr, size, CString(line_spec)) }
}

public func loglog(y: Matrix<Float64>, line_spec!:String = "") {
    let row = y.getRows()
    let col = y.getCols()
    unsafe { c_loglog_2d(y.ptr, row, col, CString(line_spec)) }
}

public func loglog(axes: AxesType, x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line {
    let size = x.getSize()
    let handle = unsafe { c_axes_loglog(axes.ptr, x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func axis(x_start: Float64, x_end: Float64, y_start: Float64, y_end: Float64) {
    unsafe { c_axis_range(x_start, x_end, y_start, y_end) }
}

public func testLogLogPlot1() {
    print("    - testLogLogPlot1\n")

    // let temp = linspace<Float64>(-1.0, 2.0, num: 50)
    // let x = temp.apply({t => pow(10.0, t)})
    let x = logspace(-1.0, 2.0, num:50)
    let y = x.apply({t => pow(2.0, t)})

    loglog(x, y)

    save("./tests/imgs/loglog_plot/loglog_1.svg", "svg")
    clear()
}

public func testLogLogPlot2() {
    print("    - testLogLogPlot2\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 50)
    let x = temp.apply({t => pow(10.0, t)})
    let y1 = x.apply({t => pow(10.0, t)})
    let y2 = x.apply({t => 1.0 / pow(10.0, t)})

    loglog(x, y1, x, y2)

    save("./tests/imgs/loglog_plot/loglog_2.svg", "svg")
    clear()
}

public func testLogLogPlot3() {
    print("    - testLogLogPlot3\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 10000)
    let x = temp.apply({t => pow(10.0, t)})
    let y = x.apply({t => 5.0 + 3.0 * sin(t)})

    loglog(x, y)
    yticks(Vector<Float64>.fromList([3.0, 4.0, 5.0, 6.0, 7.0]))
    xlabel("x")
    ylabel("5+3 sin(x)")

    save("./tests/imgs/loglog_plot/loglog_3.svg", "svg")
    clear()
}

public func testLogLogPlot4() {
    print("    - testLogLogPlot4\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 20)
    let x = temp.apply({t => pow(10.0, t)})
    let y = x.apply({t => pow(10.0, t)})

    let l = loglog(x, y, line_spec: "s")
    l.marker_face_color(0.0, 0.447, 0.741)
    xlabel("x")
    ylabel("10^x")

    save("./tests/imgs/loglog_plot/loglog_4.svg", "svg")
    clear()
}

public func testLogLogPlot5() {
    print("    - testLogLogPlot5\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 10000)
    let x = temp.apply({t => pow(10.0, t)})
    let y1 = x.apply({t => 5.0 + 3.0 * sin(t / 4.0)})
    let y2 = x.apply({t => 5.0 - 3.0 * sin(t / 4.0)})

    let l = loglog(x, y1, x, y2, line_spec: "--")
    axis(0.1, 100.0, 2.0, 8.0)

    save("./tests/imgs/loglog_plot/loglog_5.svg", "svg")
    clear()
}

public func testLogLogPlot6() {
    print("    - testLogLogPlot6\n")

    let y = Vector<Float64>.fromList([0.001, 0.01, 0.1, 1.0, 10.0, 100.0])
    loglog(y)

    save("./tests/imgs/loglog_plot/loglog_6.svg", "svg")
    clear()
}

public func testLogLogPlot7() {
    print("    - testLogLogPlot7\n")

    let y_list = [[0.001, 0.01, 0.1, 1.0, 10.0],
                [0.01, 0.1, 1.0, 10.0, 100.0],
                [0.1, 1.0, 10.0, 100.0, 1000.0]]
    let Y = Matrix<Float64>.fromMatrix(y_list)
    loglog(Y)

    save("./tests/imgs/loglog_plot/loglog_7.svg", "svg")
    clear()
}

public func testLogLogPlot8() {
    print("    - testLogLogPlot8\n")

    let temp = linspace(-1.0, 2.0, num:50)
    let x = temp.apply({t => pow(10.0, t)})

    tiledlayout(2, 1)
    let ax1 = nexttile()
    let y1 = x.apply({t => pow(10.0, t)})
    loglog(ax1, x, y1)

    let ax2 = nexttile()
    let y2 = x.apply({t => 1.0 / pow(10.0, t)})
    loglog(ax2, x, y2)

    save("./tests/imgs/loglog_plot/loglog_8.svg", "svg")
    clear()
}

public func testLogLogPlot9() {
    print("    - testLogLogPlot9\n")

    let temp = linspace(-1.0, 2.0, num:50)
    let x = temp.apply({t => pow(10.0, t)})
    let y1 = x.apply({t => pow(10.0, t)})
    let y2 = x.apply({t => 1.0 / pow(10.0, t)})
    loglog(x, y1, x, y2)

    save("./tests/imgs/loglog_plot/loglog_9.svg", "svg")
    clear()
}

public func testLogLogPlot() {
    print("  + testLogLogPlot\n")
    testLogLogPlot1()
    testLogLogPlot2()
    testLogLogPlot3()
    testLogLogPlot4()
    testLogLogPlot5()
    testLogLogPlot6()
    testLogLogPlot7()
    testLogLogPlot8()
    testLogLogPlot9()
}