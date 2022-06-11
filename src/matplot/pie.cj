package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector

foreign func c_pie(x: CPointer<Float64>, len: Int64): Unit

foreign func c_pie_ex_label(x: CPointer<Float64>, explode: CPointer<Float64>, labels: CPointer<CString>, 
                   len: Int64): Unit

public func pie(x: Vector<Float64>, explode: Vector<Float64>, labels: Array<String>) {
    let size = x.getSize()
    if (size != labels.size()) {
        throw IllegalArgumentException("pie: size of data and labels does not match")
    }
        
    var a = unsafe { malloc(UIntNative(8 * size)) }
    var labels_ptr = CPointer<CString>(a)
    for (i in 0..size) {
        unsafe { labels_ptr.write(i, CString(labels[i])) }
    }

    unsafe{ c_pie_ex_label(x.ptr, explode.ptr, labels_ptr, size) }
}

//TODO: how to use default arguments of type Vector and Array?
public func pie(x: Vector<Float64>) {
    let size = x.getSize()
    unsafe{ c_pie(x.ptr, size) }
}

public func testPie1() {
    let array_x = [1.0, 3.0, 0.5, 2.5, 2.0]
    let x = Vector<Float64>(array_x)

    pie(x)
    save("./tests/imgs/pie/pie_1.svg", "svg")
    clear()
}

public func testPie() {
    print("  + testPie\n")
    testPie1()
}
