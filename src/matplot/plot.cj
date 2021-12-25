package matplot

from linear import IntVector
from linear import FloatVector

//TODO: how to interact with c string

foreign func c_plot_1(x: CPointer<Float64>, x_len: IntNative, y: CPointer<Float64>, y_len: IntNative): Unit
foreign func c_hold(v: Bool): Unit
foreign func c_show(): Unit

external func plot(x: FloatVector, y: FloatVector): Unit {
    let x_len = x.size
    let y_len = y.size    
    unsafe {
        c_plot_1(x.data, IntNative(x_len), y.data, IntNative(y_len))
    }
}

external func hold(v: Bool): Unit {
    unsafe { c_hold(v) }
}

external func show(): Unit {
    unsafe { c_show() }
}