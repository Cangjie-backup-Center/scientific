package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

foreign func c_loglog(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): CPointer<Unit>

public func loglog(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line {
    let size = x.getSize()
    let handle = unsafe { c_loglog(x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func testLogLogPlot1() {
    print("    - testLogLogPlot1\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 50)
    let x = temp.apply({t => pow(10.0, t)})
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

    loglog(x, y2)

    save("./tests/imgs/loglog_plot/loglog_2.svg", "svg")
    clear()
}

public func testLogLogPlot3() {
    print("    - testLogLogPlot3\n")

    let temp = linspace<Float64>(-1.0, 2.0, num: 10000)
    let x = temp.apply({t => pow(10.0, t)})
    let y = x.apply({t => 5.0 + 3.0 * sin(t)})

    loglog(x, y)
    yticks(Tensor<Float64>.fromList([3.0, 4.0, 5.0, 6.0, 7.0]))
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

public func testLogLogPlot() {
    print("  + testLogLogPlot\n")
    testLogLogPlot1()
    testLogLogPlot2()
    testLogLogPlot3()
    testLogLogPlot4()
}