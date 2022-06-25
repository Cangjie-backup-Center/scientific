package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace
import stats.random.*

foreign func c_scatter3(
    x: CPointer<Float64>, x_len: Int64,
    y: CPointer<Float64>, y_len: Int64,
    z: CPointer<Float64>, z_len: Int64,
    line_spec: CString): CPointer<Unit>

foreign func c_scatter3_with_size(
    x: CPointer<Float64>, y: CPointer<Float64>,
    z: CPointer<Float64>, size: CPointer<Float64>,
    len: Int64, line_spec: CString): CPointer<Unit>

public func scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, line_spec!:String = "") {
    let size = x.size()
    let handle = unsafe { c_scatter3(x.ptr, size, y.ptr, size, z.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, sz: Vector<Float64>,
            line_spec!:String = "") {
    let size = x.size()
    let handle = unsafe { c_scatter3_with_size(x.ptr, y.ptr, z.ptr, sz.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func testScatter3Plot4() {
    print("    - testScatter3Plot4\n")
    let r: Random = Random(1)
    let z = linspace(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cos) * 2.0 + rand(r, 250)
    let y = z.apply(sin) * 2.0 + rand(r, 250)
    scatter3(x, y, z, line_spec: "filled")

    save("./tests/imgs/scatter3_plot/scatter3Plot_4.svg", "svg")
    clear()
}

public func testScatter3Plot5() {
    print("    - testScatter3Plot5\n")
    let r: Random = Random(1)
    let z = linspace(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cos) * 2.0 + rand(r, 250)
    let y = z.apply(sin) * 2.0 + rand(r, 250)
    scatter3(x, y, z, line_spec: "*")

    save("./tests/imgs/scatter3_plot/scatter3Plot_5.svg", "svg")
    clear()
}


public func testScatter3Plot() {
    print("  + testScatter3Plot\n")
    testScatter3Plot4()
    testScatter3Plot5()
    // testScatter3Plot3()
}
