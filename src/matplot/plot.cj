package matplot

from ffi import c.*
from std import math.*
import linear.Tensor
import linear.linspace

/* x and y are pointers. */
foreign func c_plot(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): Unit
/* x and y are pointers. */
foreign func c_plot_1(x: Int64, x_len: Int64, y: Int64, y_len: Int64): Unit
foreign func c_hold(v: Bool): Unit
foreign func c_show(): Unit

external func plot(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = "") {
    if (!(x.isVector() && y.isVector() && x.getSize() == y.getSize())) {
        throw IllegalArgumentException("plot: input are not vectors of the same size.")
    }
    let size = x.getSize()
    unsafe { c_plot(x.ptr, size, y.ptr, size, CString(line_spec)) }
}

external func plot(y: Tensor<Float64>, line_spec!:String = "") {
    if (!y.isVector()) {
        throw IllegalArgumentException("plot: input must be a vector.")
    }
    let size = y.getSize()
    let x = Tensor<Float64>(size, {i => Float64(i+1)})
    plot(x, y, line_spec:line_spec)
}

external func hold(v: Bool): Unit {
    unsafe { c_hold(v) }
}

external func show(): Unit {
    unsafe { c_show() }
}

external func testPlot() {
    let x = linspace<Float64>(0.0, 2.0 * PI64)
    let y = x.apply(sin)
    plot(x, y, line_spec:"-o")
    hold(true)
    plot(x, y.apply({y => -y}), line_spec:"--xr")
    plot(x, x.apply({x => x / PI64 - 1.0}), line_spec:"-:gs")
    plot(Tensor<Float64>.fromList([1.0, 0.7, 0.4, 0.0, -0.4, -0.7, -1.0]), line_spec:"k")
    show()
}