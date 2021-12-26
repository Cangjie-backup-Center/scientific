package matplot

from ffi import c.*
from std import math.*
import linear.Tensor
import linear.linspace

/* x and y are pointers. Return pointer to matplot::line. */
foreign func c_plot(x: Int64, x_len: Int64, y: Int64, y_len: Int64, line_spec: CString): CPointer<Unit>
foreign func c_hold(v: Bool): Unit
foreign func c_show(): Unit
/* line, indices are pointers. Return pointer to matplot::line. */
foreign func c_marker_indices(line: Int64, indices: Int64, indices_len: Int64): CPointer<Unit>

external class Line {
    var ptr: Int64 = 0

    /* Input is a pointer to matplot::line. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }

    func marker_indices(indices: Tensor<Int64>) {
        if (!indices.isVector()) {
            throw IllegalArgumentException("marker_indices: input must be a vector.")
        }
        let size = indices.getSize()
        let handle = unsafe { c_marker_indices(this.ptr, indices.ptr, size) }
        this.ptr = handle.getAddress()
    }
}

external func plot(x: Tensor<Float64>, y: Tensor<Float64>, line_spec!:String = ""): Line {
    if (!(x.isVector() && y.isVector() && x.getSize() == y.getSize())) {
        throw IllegalArgumentException("plot: input are not vectors of the same size.")
    }
    let size = x.getSize()
    let handle = unsafe { c_plot(x.ptr, size, y.ptr, size, CString(line_spec)) }
    return Line(handle)
}

external func plot(y: Tensor<Float64>, line_spec!:String = "") {
    if (!y.isVector()) {
        throw IllegalArgumentException("plot: input must be a vector.")
    }
    let size = y.getSize()
    let x = Tensor<Float64>(size, {i => Float64(i+1)})
    return plot(x, y, line_spec:line_spec)
}

external func hold(v: Bool): Unit {
    unsafe { c_hold(v) }
}

external func show(): Unit {
    unsafe { c_show() }
}

external func testPlot1() {
    let x = linspace<Float64>(0.0, 2.0 * PI64)
    let y = x.apply(sin)
    plot(x, y, line_spec:"-o")
    hold(true)
    plot(x, y.apply({y => -y}), line_spec:"--xr")
    plot(x, x.apply({x => x / PI64 - 1.0}), line_spec:"-:gs")
    plot(Tensor<Float64>.fromList([1.0, 0.7, 0.4, 0.0, -0.4, -0.7, -1.0]), line_spec:"k")
    hold(false)
    show()
}

external func testPlot5() {
    let x = linspace<Float64>(0.0, 10.0)
    let y = x.apply(sin)
    plot(x, y, line_spec:"-o").marker_indices(Tensor<Int64>.fromList(
        [0, 5, 10, 15, 20, 25, 30, 35, 40, 45,
         50, 55, 60, 65, 70, 75, 80, 85, 90, 95]))
    show()
}
