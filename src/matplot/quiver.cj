package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.linspace
import linear.apply2

foreign func c_quiver(x: CPointer<Float64>, y: CPointer<Float64>, 
                      u: CPointer<Float64>, v: CPointer<Float64>,
                      rows: Int64, cols: Int64, scale: Float64, line_spec: CString): Unit

foreign func c_feather(u: CPointer<Float64>, v: CPointer<Float64>, len: Int64):Unit

public func quiver(x: Matrix<Float64>, y: Matrix<Float64>,
                   u: Matrix<Float64>, v: Matrix<Float64>,
                   scale!: Float64 = 1.0, line_spec!: String = "") {
    let row = x.getRows()
    let col = x.getCols()
    unsafe{ c_quiver(x.ptr, y.ptr, u.ptr, v.ptr, row, col, scale, CString(line_spec)) }
}

public func feather(u: Vector<Float64>, v: Vector<Float64>) {
    unsafe { c_feather(u.ptr, v.ptr, u.size()) }
}

public func testQuiver1() {
    let data1 = linspace(0.0, 2.0, num:11)
    let (x, y) = meshgrid(data1, data1)

    let u = apply2(x, y, {t1: Float64, t2:Float64 => cos(t1) * t2})
    let v = apply2(x, y, {t1: Float64, t2:Float64 => sin(t1) * t2})

    quiver(x, y, u, v)
    save("./tests/imgs/quiver/quiver_1.svg", "svg")
    clear()
}

public func testQuiver2() {
    let data1 = linspace(0.0, 2.0, num:11)
    let (x, y) = meshgrid(data1, data1)

    let u = apply2(x, y, {t1: Float64, t2:Float64 => cos(t1) * t2})
    let v = apply2(x, y, {t1: Float64, t2:Float64 => sin(t1) * t2})

    quiver(x, y, u, v, scale:2.0)
    save("./tests/imgs/quiver/quiver_2.svg", "svg")
    clear()
}

public func testQuiver3() {
    let data1 = linspace(0.0, 2.0, num:11)
    let (x, y) = meshgrid(data1, data1)

    let u = apply2(x, y, {t1: Float64, t2:Float64 => cos(t1) * t2})
    let v = apply2(x, y, {t1: Float64, t2:Float64 => sin(t1) * t2})

    quiver(x, y, u, v, scale:0.0)
    save("./tests/imgs/quiver/quiver_3.svg", "svg")
    clear()
}

public func testFeather1() {
    let theta = linspace(-PI64/2.0, PI64*2.0, num:17)
    let rho = linspace(2.0, 2.0, num:17)

    let u = apply2(rho, theta, {r:Float64, t:Float64 => r * cos(t)})
    let v = apply2(rho, theta, {r:Float64, t:Float64 => r * sin(t)})

    feather(u,v)
    save("./tests/imgs/feather/feather_1.svg", "svg")
    clear()
}

public func testQuiver() {
    testQuiver1()
    testQuiver2()
    testQuiver3()

    // TODO: gradient() and return type
    // testQuiver4()
    // testQuiver5()
    testFeather1()
}