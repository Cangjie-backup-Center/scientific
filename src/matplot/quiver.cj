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
                      rows: Int64, cols: Int64, scale: Float64, line_spec: CString): CPointer<Unit>

foreign func c_quiver_m(x: CPointer<Float64>, y: CPointer<Float64>, 
                        u: CPointer<Float64>, v: CPointer<Float64>, m: CPointer<Float64>,
                        rows: Int64, cols: Int64, scale: Float64, line_spec: CString): CPointer<Unit>

foreign func c_vectors_normalize(ptr: CPointer<Unit>, b: Bool): CPointer<Unit>
foreign func c_vectors_line_width(ptr: CPointer<Unit>, width: Float32): CPointer<Unit>

foreign func c_feather(u: CPointer<Float64>, v: CPointer<Float64>, len: Int64): CPointer<Unit>

public class Vectors {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::vectors */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func normalize(b: Bool) {
        this.ptr = unsafe { c_vectors_normalize(this.ptr, b) }
        return this
    }

    public func line_width(width: Float32) {
        this.ptr = unsafe { c_vectors_line_width(this.ptr, width) }
        return this
    }
}

public func quiver(x: Matrix<Float64>, y: Matrix<Float64>,
                   u: Matrix<Float64>, v: Matrix<Float64>,
                   scale!: Float64 = 1.0, line_spec!: String = ""): Vectors {
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_quiver(x.ptr, y.ptr, u.ptr, v.ptr, row, col, scale, CString(line_spec)) }
    return Vectors(handle)
}

public func quiver(x: Matrix<Float64>, y: Matrix<Float64>,
                   u: Matrix<Float64>, v: Matrix<Float64>, m: Matrix<Float64>,
                   scale!: Float64 = 1.0, line_spec!: String = ""): Vectors {
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_quiver_m(x.ptr, y.ptr, u.ptr, v.ptr, m.ptr, row, col, scale, CString(line_spec)) }
    return Vectors(handle)
}

public func feather(u: Vector<Float64>, v: Vector<Float64>): Vectors {
    let handle = unsafe { c_feather(u.ptr, v.ptr, u.size()) }
    return Vectors(handle)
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

public func testQuiver4() {
    let data1 = linspace(-2.0, 2.0, num:21)
    let (x, y, z) = meshgrid(data1, data1, {
        x:Float64, y:Float64 => x * exp(-pow(x, 2.0) - pow(y, 2.0))})
    let (dx, dy) = gradient(z, spacing_x: 0.2, spacing_y: 0.2)
    contour(x, y, z)
    hold(true)
    quiver(x, y, dx, dy)
    save("./tests/imgs/quiver/quiver_4.svg", "svg")
    clear()
}

public func testQuiver5() {
    let data1 = linspace(-2.5, 2.5, num:21)
    let (x, y, u) = meshgrid(data1, data1, {
        x:Float64, y:Float64 => cos(x) * sin(x + y)})
    let v = apply2(x, y, {x: Float64, y: Float64 => sin(y) * cos(x + y)})
    let m = apply2(u, v, {u: Float64, v: Float64 => sqrt(u * u + v * v)})
    quiver(x, y, u, v, m, scale:0.2).normalize(true).line_width(1.5)
    save("./tests/imgs/quiver/quiver_5.svg", "svg")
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
    testQuiver4()
    testQuiver5()

    testFeather1()
}