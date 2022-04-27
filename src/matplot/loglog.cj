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

    let dummy = linspace<Float64>(-1.0, 2.0, num: 50)
    let x = dummy.apply({t => pow(10.0, t)})
    let y = x.apply({t => pow(2.0, t)})

    loglog(x, y)

    save("./tests/imgs/loglog_plot/loglog_1.svg", "svg")
    clear()
}

public func testLogLogPlot() {
    print("  + testLogLogPlot\n")
    testLogLogPlot1()
}