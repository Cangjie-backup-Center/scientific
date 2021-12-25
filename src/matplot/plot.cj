package matplot

from linear import IntVector
from linear import FloatVector

//TODO: how to interact with c string

foreign func _plot_1(_x: CPointer<Float64>, x_len: IntNative, _y: CPointer<Float64>, y_len: IntNative): Unit
foreign func _hold(_v: Bool): Unit
foreign func _show(): Unit

external func plot(x: FloatVector, y: FloatVector): Unit {
    let x_len = x.size
    let y_len = y.size    
    unsafe {
        _plot_1(x.data, IntNative(x_len), y.data, IntNative(y_len))
    }
}

external func hold(v: Bool): Unit {
    unsafe { _hold(v) }
}

external func show(): Unit {
    unsafe { _show() }
}