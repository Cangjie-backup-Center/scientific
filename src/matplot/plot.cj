package matplot

from ffi import c.*
import linear.IntVector
import linear.FloatVector

//TODO: how to interact with c string

foreign func c_plot(x: CPointer<Float64>, x_len: Int64,
                    y: CPointer<Float64>, y_len: Int64, line_spec: CString): Unit
foreign func c_plot_1(x: CPointer<Float64>, x_len: Int64,
                      y: CPointer<Float64>, y_len: Int64): Unit
foreign func c_hold(v: Bool): Unit
foreign func c_show(): Unit

external func plot(x: FloatVector, y: FloatVector, line_spec: CString) {
    unsafe {
        c_plot(x.data, x.size, y.data, y.size, line_spec)
    }
}

external func plot(x: FloatVector, y: FloatVector): Unit {
    unsafe {
        c_plot_1(x.data, x.size, y.data, y.size)
    }
}

external func hold(v: Bool): Unit {
    unsafe { c_hold(v) }
}

external func show(): Unit {
    unsafe { c_show() }
}

external func testPlot() {
    let x = FloatVector(5)
    let y = FloatVector(5)
    for (i in 0..5) {
        x[i] = Float64(i)
        y[i] = Float64(i * i)
    }
    plot(x, y, CString("--xr"))
    show()
}