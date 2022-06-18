package matplot

from std import ffi.c.*

import linear.apply2
import linear.gradient

/* Surface */
foreign func c_surf(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_surf_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Surface with contour */
foreign func c_surfc(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_surfc_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Returns pointer to AxisType */
foreign func c_colorbar(): CPointer<Unit>

/* Set color map */
foreign func c_colormap(r: Float32, g: Float32, b: Float32): Unit

/* Takes and returns pointer to Surface */
foreign func c_face_alpha(s: CPointer<Unit>, face_alpha: Float32): CPointer<Unit>
foreign func c_edge_color(s: CPointer<Unit>, c: CString): CPointer<Unit>
foreign func c_edge_color_f4(s: CPointer<Unit>, r: Float32, g: Float32, b: Float32, a: Float32): CPointer<Unit>
foreign func c_lighting(s: CPointer<Unit>, lighting: Bool): CPointer<Unit>
foreign func c_palette_map_at_surface(s: CPointer<Unit>, b: Bool): CPointer<Unit>
foreign func c_hidden_3d(s: CPointer<Unit>, b: Bool): CPointer<Unit>

/* Obtain contour line-spec for Surface */
foreign func c_contour_line_spec(s: CPointer<Unit>): CPointer<Unit>

/* Takes and returns pointer to Line spec */
foreign func c_line_spec_color(line_spec: CPointer<Unit>, c: CString): CPointer<Unit>

/* Mesh */
foreign func c_mesh(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_mesh_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Mesh with contour */
foreign func c_meshc(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_meshc_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Mesh with curtain */
foreign func c_meshz(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

foreign func c_meshz_color(
    X: CPointer<Float64>, Y: CPointer<Float64>, Z: CPointer<Float64>, C: CPointer<Float64>,
    row: Int64, col: Int64): CPointer<Unit>

/* Special test function */
public func peaks(x: Float64, y: Float64): Float64 {
    return 3.0 * pow(1.0 - x, 2.0) * exp(-pow(x, 2.0) - pow(y + 1.0, 2.0)) -
           10.0 * (x / 5.0 - pow(x, 3.0) - pow(y, 5.0)) *
                exp(-pow(x, 2.0) - pow(y, 2.0)) -
           1.0 / 3.0 * exp(-pow(x + 1.0, 2.0) - pow(y, 2.0))
}

public class LineSpec {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::line_spec */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func color(c: String) {
        unsafe { c_line_spec_color(this.ptr, CString(c)) }
    }
}

public class Surface {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::surface */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func face_alpha(face_alpha: Float32): Surface {
        this.ptr = unsafe { c_face_alpha(this.ptr, face_alpha) }
        return this
    }

    public func edge_color(str: String): Surface {
        this.ptr = unsafe { c_edge_color(this.ptr, CString(str)) }
        return this
    }

    public func edge_color(r: Float32, g: Float32, b: Float32, a: Float32): Surface {
        this.ptr = unsafe { c_edge_color_f4(this.ptr, r, g, b, a) }
        return this
    }

    public func lighting(lighting: Bool): Surface {
        this.ptr = unsafe { c_lighting(this.ptr, lighting) }
        return this
    }

    public func palette_map_at_surface(b: Bool): Surface {
        this.ptr = unsafe { c_palette_map_at_surface(this.ptr, b) }
        return this
    }

    public func hidden_3d(b: Bool): Surface {
        this.ptr = unsafe { c_hidden_3d(this.ptr, b) }
        return this
    }

    public func contour_line_spec(): LineSpec {
        let handle = unsafe { c_contour_line_spec(this.ptr) }
        return LineSpec(handle)
    }
}

public func colorbar(): AxisType {
    let handle = unsafe { c_colorbar() }
    return AxisType(handle)
}

public func colormap(r: Float32, g: Float32, b: Float32): Unit {
    unsafe { c_colormap(r, g, b) }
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

public func surfc(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_surfc(x.ptr, y.ptr, z.ptr, row, col) }
    return Surface(handle)
}

public func surfc(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>, c: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape() || x.shape() != c.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_surfc_color(x.ptr, y.ptr, z.ptr, c.ptr, row, col) }
    return Surface(handle)
}

public func mesh(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_mesh(x.ptr, y.ptr, z.ptr, row, col) }
    return Surface(handle)
}

public func mesh(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>, c: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape() || x.shape() != c.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_mesh_color(x.ptr, y.ptr, z.ptr, c.ptr, row, col) }
    return Surface(handle)
}

public func meshc(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_meshc(x.ptr, y.ptr, z.ptr, row, col) }
    return Surface(handle)
}

public func meshc(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>, c: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape() || x.shape() != c.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_meshc_color(x.ptr, y.ptr, z.ptr, c.ptr, row, col) }
    return Surface(handle)
}

public func meshz(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_meshz(x.ptr, y.ptr, z.ptr, row, col) }
    return Surface(handle)
}

public func meshz(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>, c: Matrix<Float64>): Surface {
    if (x.shape() != y.shape() || x.shape() != z.shape() || x.shape() != c.shape()) {
        throw IllegalArgumentException("surf: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_meshz_color(x.ptr, y.ptr, z.ptr, c.ptr, row, col) }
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

public func testSurfaceContour1() {
    let x = linspace(-5.0, 5.0, num: 70)
    let y = linspace(-5.0, 5.0, num: 70)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 =>
        20.0 + pow(x, 2.0) - 10.0 * cos(2.0 * PI64 * x) +
               pow(y, 2.0) - 10.0 * cos(2.0 * PI64 * y)})
    surfc(X, Y, Z)
    save("./tests/imgs/surface_contour/surface_contour_1.svg", "svg")
    clear()
}

public func testSurfaceContour2() {
    let x = linspace(1.0, 10.0, num: 30)
    let y = linspace(1.0, 20.0, num: 30)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    surfc(X, Y, Z)
    save("./tests/imgs/surface_contour/surface_contour_2.svg", "svg")
    clear()
}

public func testSurfaceContour3() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    surfc(X, Y, Z, C)
    colorbar()
    save("./tests/imgs/surface_contour/surface_contour_3.svg", "svg")
    clear()
}

public func testSurfaceContour4() {
    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    surfc(X, Y, Z).edge_color(0.0, 1.0, 0.0, 0.0)
    colormap(0.0, 0.0, 1.0)
    save("./tests/imgs/surface_contour/surface_contour_4.svg", "svg")
    clear()
}

public func testMesh1() {
    let x = linspace(-8.0, 8.0, num: 40)
    let (X, Y) = meshgrid(x, x)
    let size = x.size()
    let Z = empty<Float64>(size, size)
    for (i in 0..size) {
        for (j in 0..size) {
            let R = sqrt(pow(X[i,j], 2.0) + pow(Y[i,j], 2.0)) + 1e-10
            Z[i,j] = sin(R) / R
        }
    }
    mesh(X, Y, Z)
    save("./tests/imgs/mesh/mesh_1.svg", "svg")
    clear()
}

public func testMesh2() {
    let x = linspace(-8.0, 8.0, num: 40)
    let (X, Y) = meshgrid(x, x)
    let size = x.size()
    let Z = empty<Float64>(size, size)
    for (i in 0..size) {
        for (j in 0..size) {
            let R = sqrt(pow(X[i,j], 2.0) + pow(Y[i,j], 2.0)) + 1e-10
            Z[i,j] = sin(R) / R
        }
    }
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    mesh(X, Y, Z, C)
    save("./tests/imgs/mesh/mesh_2.svg", "svg")
    clear()
}

public func testMesh3() {
    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    mesh(X, Y, Z).palette_map_at_surface(true).face_alpha(0.5)
    save("./tests/imgs/mesh/mesh_3.svg", "svg")
    clear()
}

public func testMesh4() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    mesh(X, Y, Z).hidden_3d(false)
    save("./tests/imgs/mesh/mesh_4.svg", "svg")
    clear()
}

public func testMeshContour1() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    meshc(X, Y, Z)
    save("./tests/imgs/mesh_contour/mesh_contour_1.svg", "svg")
    clear()
}

public func testMeshContour2() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let C = apply2(X, Y, {x: Float64, y: Float64 => x * y})
    meshc(X, Y, Z, C)
    colorbar()
    save("./tests/imgs/mesh_contour/mesh_contour_2.svg", "svg")
    clear()
}

public func testMeshContour3() {
    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    let s: Surface = meshc(X, Y, Z)
    s.edge_color("r")
    s.contour_line_spec().color("b")
    save("./tests/imgs/mesh_contour/mesh_contour_3.svg", "svg")
    clear()
}

public func testMeshCurtain1() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    meshz(X, Y, Z)
    save("./tests/imgs/mesh_curtain/mesh_curtain_1.svg", "svg")
    clear()
}

public func testMeshCurtain2() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let (FX, FY) = gradient(Z, spacing_x: 6.0 / 49.0, spacing_y: 6.0 / 49.0)
    meshz(X, Y, Z, FX)
    colorbar()
    save("./tests/imgs/mesh_curtain/mesh_curtain_2.svg", "svg")
    clear()
}

public func testMeshCurtain3() {
    let x = linspace(-5.0, 5.0, num: 30)
    let (X, Y, Z) = meshgrid(x, x, {x: Float64, y: Float64 => y * sin(x) - x * cos(y)})
    meshz(X, Y, Z).edge_color("b")
    save("./tests/imgs/mesh_curtain/mesh_curtain_3.svg", "svg")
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

public func testSurfaceContour() {
    testSurfaceContour1()
    testSurfaceContour2()
    testSurfaceContour3()
    testSurfaceContour4()
}

public func testMesh() {
    testMesh1()
    testMesh2()
    testMesh3()
    testMesh4()
}

public func testMeshContour() {
    testMeshContour1()
    testMeshContour2()
    testMeshContour3()
}

public func testMeshCurtain() {
    testMeshCurtain1()
    testMeshCurtain2()
    testMeshCurtain3()
}
