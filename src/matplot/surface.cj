package matplot

from std import ffi.c.*

import linear.apply2

foreign func c_surf(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_surf_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Returns pointer to AxisType */
foreign func c_colorbar(): CPointer<Unit>

/* Takes and returns pointer to Surface */
foreign func c_face_alpha(s: CPointer<Unit>, face_alpha: Float32): CPointer<Unit>
foreign func c_edge_color(s: CPointer<Unit>, c: CString): CPointer<Unit>
foreign func c_lighting(s: CPointer<Unit>, lighting: Bool): CPointer<Unit>


public class Surface {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::surface */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func face_alpha(face_alpha: Float32) {
        this.ptr = unsafe { c_face_alpha(this.ptr, face_alpha) }
        return this
    }

    public func edge_color(str: String) {
        this.ptr = unsafe { c_edge_color(this.ptr, CString(str)) }
        return this
    }

    public func lighting(lighting: Bool) {
        this.ptr = unsafe { c_lighting(this.ptr, lighting) }
        return this
    }
}

public func colorbar(): AxisType {
    let handle = unsafe { c_colorbar() }
    return AxisType(handle)
}

public func surf(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_surf(x.ptr, y.ptr, z.ptr, row, col) }
    return Surface(handle)
}

public func surf(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>, c: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape() || x.shape() != c.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_surf_color(x.ptr, y.ptr, z.ptr, c.ptr, row, col) }
    return Surface(handle)
}

public func testSurface1() {
    let x = linspace(-5.0, 5.0, num: 40)
    let y = linspace(-5.0, 5.0, num: 40)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 =>
        20.0 + pow(x, 2.0) - 10.0 * cos(2.0 * PI64 * x) +
               pow(y, 2.0) - 10.0 * cos(2.0 * PI64 * y)})
    surf(X, Y, Z)
    save("./tests/imgs/surface/surface_1.svg", "svg")
    clear()
}

public func testSurface2() {
    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    surf(X, Y, Z)
    save("./tests/imgs/surface/surface_2.svg", "svg")
    clear()
}

public func testSurface3() {
    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    surf(X, Y, Z, C)
    colorbar()
    save("./tests/imgs/surface/surface_3.svg", "svg")
    clear()
}

public func testSurface4() {
    let x = linspace(-5.0, 5.0, num:30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    surf(X, Y, Z).face_alpha(0.5).edge_color("none")
    save("./tests/imgs/surface/surface_4.svg", "svg")
    clear()
}

public func testSurface5() {
    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    surf(X, Y, Z).lighting(true)
    save("./tests/imgs/surface/surface_5.svg", "svg")
    clear()
}

public func testSurface6() {
    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    surf(X, Y, Z).edge_color("none").lighting(true)
    save("./tests/imgs/surface/surface_6.svg", "svg")
    clear()
}

public func testSurface() {
    testSurface1()
    testSurface2()
    testSurface3()
    testSurface4()
    testSurface5()
    testSurface6()
}
