package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

foreign func c_plot3(x: Int64, x_len: Int64, y: Int64, y_len: Int64,
                        z: Int64, z_len: Int64, line_spec: CString): CPointer<Unit>

external func plot3(x: Tensor<Float64>, y: Tensor<Float64>, z: Tensor<Float64>, line_spec!:String = ""): Line {
    let size = x.getSize()
    let handle = unsafe { c_plot3(x.ptr, size, y.ptr, size, z.ptr, size, CString(line_spec)) }
    return Line(handle)
}

external func testPlot3d1() {
    print("    - testPlot3d1\n")
    let t = linspace<Float64>(0.0, 10.0 * PI64, num: 500)
    let st = t.apply(sin)
    let ct = t.apply(cos)
    plot3(st, ct, t)
    save("./tests/imgs/line_plot_3d/plot3d_1.svg", "svg")
    clear()
}

external func testPlot3d() {
    testPlot3d1()
}