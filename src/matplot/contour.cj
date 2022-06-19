package matplot

from std import ffi.c.*

/* Contour */
foreign func c_contour(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, line_spec: CString): CPointer<Unit>

foreign func c_contour_nlevels(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, n_levels: Int64, line_spec: CString): CPointer<Unit>

foreign func c_contour_levels(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, levels: CPointer<Float64>, n_levels: Int64,
    line_spec: CString): CPointer<Unit>

/* Filled contours */
foreign func c_contourf(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, line_spec: CString): CPointer<Unit>

foreign func c_contourf_nlevels(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, n_levels: Int64, line_spec: CString): CPointer<Unit>

foreign func c_contourf_levels(
    x: CPointer<Float64>, y: CPointer<Float64>, z: CPointer<Float64>,
    row: Int64, col: Int64, levels: CPointer<Float64>, n_levels: Int64,
    line_spec: CString): CPointer<Unit>

/* Other functions on contours */
foreign func c_contour_text(contour: CPointer<Unit>, b: Bool): CPointer<Unit>
foreign func c_contour_line_width(contour: CPointer<Unit>, width: Float32): CPointer<Unit>
foreign func c_contour_font_size(contour: CPointer<Unit>, font_size: Float32): CPointer<Unit>
foreign func c_contour_font_color(contour: CPointer<Unit>, color: CString): CPointer<Unit>
foreign func c_contour_font_weight(contour: CPointer<Unit>, weight: CString): CPointer<Unit>

public class Contours {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::contours */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func contour_text(b: Bool) {
        this.ptr = unsafe { c_contour_text(this.ptr, b) }
        return this
    }

    public func line_width(width: Float32) {
        this.ptr = unsafe { c_contour_line_width(this.ptr, width) }
        return this
    }

    public func font_size(font_size: Float32) {
        this.ptr = unsafe { c_contour_font_size(this.ptr, font_size) }
        return this
    }

    public func font_color(color: String) {
        this.ptr = unsafe { c_contour_font_color(this.ptr, CString(color)) }
        return this
    }

    public func font_weight(weight: String) {
        this.ptr = unsafe { c_contour_font_weight(this.ptr, CString(weight)) }
        return this
    }
}

public func contour(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                    line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_contour(
        x.ptr, y.ptr, z.ptr, row, col, CString(line_spec)) }
    return Contours(handle)
}

public func contour(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                    n_levels: Int64, line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_contour_nlevels(
        x.ptr, y.ptr, z.ptr, row, col, n_levels, CString(line_spec)) }
    return Contours(handle)
}

public func contour(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                    levels: Vector<Float64>, line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let n_levels = levels.size()
    let handle = unsafe { c_contour_levels(
        x.ptr, y.ptr, z.ptr, row, col, levels.ptr, n_levels, CString(line_spec)) }
    return Contours(handle)
}

public func contourf(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                     line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_contourf(
        x.ptr, y.ptr, z.ptr, row, col, CString(line_spec)) }
    return Contours(handle)
}

public func contourf(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                     n_levels: Int64, line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let handle = unsafe { c_contourf_nlevels(
        x.ptr, y.ptr, z.ptr, row, col, n_levels, CString(line_spec)) }
    return Contours(handle)
}

public func contourf(x: Matrix<Float64>, y: Matrix<Float64>, z: Matrix<Float64>,
                     levels: Vector<Float64>, line_spec!:String = ""): Contours {
    if (x.shape() != y.shape() || x.shape() != z.shape()) {
        throw IllegalArgumentException("contour: dimension mismatch")
    }
    let row = x.getRows()
    let col = x.getCols()
    let n_levels = levels.size()
    let handle = unsafe { c_contourf_levels(
        x.ptr, y.ptr, z.ptr, row, col, levels.ptr, n_levels, CString(line_spec)) }
    return Contours(handle)
}

public func testContour1() {
    let x = linspace(-2.0 * PI64, 2.0 * PI64)
    let y = linspace(0.0, 4.0 * PI64)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    contour(X, Y, Z)
    save("./tests/imgs/contour/contour_1.svg", "svg")
    clear()
}

public func testContour2() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contour(X, Y, Z, 20)
    save("./tests/imgs/contour/contour_2.svg", "svg")
    clear()
}

public func testContour3() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contour(X, Y, Z, vector([1.0]))
    save("./tests/imgs/contour/contour_3.svg", "svg")
    clear()
}

public func testContour4() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contour(X, Y, Z, line_spec:"--")
    save("./tests/imgs/contour/contour_4.svg", "svg")
    clear()
}

public func testContour5() {
    let x = linspace(-3.0, 3.0, num: 46)
    let y = linspace(-3.0, 3.0, num: 46)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 =>
        x * exp(-pow(x, 2.0) - pow(y, 2.0))})
    contour(X, Y, Z).contour_text(true)
    save("./tests/imgs/contour/contour_5.svg", "svg")
    clear()
}

public func testContour6() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contour(X, Y, Z).line_width(3.0)
    save("./tests/imgs/contour/contour_6.svg", "svg")
    clear()
}

public func testContour7() {
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    let c: Contours = contour(X, Y, Z)
    c.contour_text(true)
    c.font_size(15.0)
    c.font_color("blue")
    c.font_weight("bold")
    save("./tests/imgs/contour/contour_7.svg", "svg")
    clear()
}

public func testContour8() {
    let x = linspace(-3.0, 3.0, num: 49)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    for (i in 0..49) {
        Z[i,25] = NaN64
    }
    contour(X, Y, Z).contour_text(true)
    save("./tests/imgs/contour/contour_8.svg", "svg")
    clear()
}

public func testFilledContour1() {
    print("Test filled contour 1")
    let x = linspace(-3.0, 3.0, num: 5)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contourf(X, Y, Z)
    save("./tests/imgs/contourf/contourf_1.svg", "svg")
    clear()
}

public func testFilledContour2() {
    print("Test filled contour 2")
    let x = linspace(-2.0 * PI64, 2.0 * PI64, num: 50)
    let y = linspace(0.0, 4.0 * PI64, num: 50)
    let (X, Y, Z) = meshgrid(x, y, {x: Float64, y: Float64 => sin(x) + cos(y)})
    contourf(X, Y, Z, 10)
    save("./tests/imgs/contourf/contourf_2.svg", "svg")
    clear()
}

public func testFilledContour3() {
    print("Test filled contour 3")
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contourf(X, Y, Z, vector([2.0, 3.0])).contour_text(true)
    save("./tests/imgs/contourf/contourf_3.svg", "svg")
    clear()
}

public func testFilledContour4() {
    print("Test filled contour 4")
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contourf(X, Y, Z, vector([2.0]))
    save("./tests/imgs/contourf/contourf_4.svg", "svg")
    clear()
}

public func testFilledContour5() {
    print("Test filled contour 5")
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contourf(X, Y, Z, line_spec:"--")
    save("./tests/imgs/contourf/contourf_5.svg", "svg")
    clear()
}

public func testFilledContour6() {
    print("Test filled contour 6")
    let x = linspace(-3.0, 3.0, num: 50)
    let (X, Y, Z) = meshgrid(x, x, peaks)
    contourf(X, Y, Z).line_width(3.0)
    save("./tests/imgs/contourf/contourf_6.svg", "svg")
    clear()
}

public func testContour() {
    testContour1()
    testContour2()
    testContour3()
    testContour4()
    testContour5()
    testContour6()
    testContour7()
    testContour8()
}

public func testFilledContour() {
    testFilledContour1()
    testFilledContour2()
    testFilledContour3()
    testFilledContour4()
    testFilledContour5()
    testFilledContour6()
}