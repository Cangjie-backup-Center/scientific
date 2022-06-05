package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Matrix
import linear.linspace

foreign func c_gcf(): CPointer<Unit>
foreign func c_get_figure_width(figure: Int64): UInt32
foreign func c_figure_width(figure: Int64, w: UInt32): Unit
foreign func c_x_position(figure: Int64, x: UInt32): Unit
foreign func c_y_position(figure: Int64, y: UInt32): Unit
foreign func c_area(y: CPointer<Float64>, row: Int64, col: Int64, base: Float64, stacked: Bool): Unit

public class FigureType {
    var ptr: Int64 = 0

    /* Input is a pointer to matplot::figure_type. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }

    func width() {
        return unsafe{ c_get_figure_width(this.ptr) }
    }

    func width(w: UInt32) {
        unsafe { c_figure_width(this.ptr, w)}
    }

    func x_position(x: UInt32) {
        unsafe { c_x_position(this.ptr, x) }
    }

    func y_position(y: UInt32) {
        unsafe { c_y_position(this.ptr, y) }
    }
}

public func gcf(): FigureType {
    let f = unsafe { c_gcf() }
    return FigureType(f)
}

public func area(x: Matrix<Float64>, base!: Float64 = 0.0, stacked!: Bool = true) {
    let row = x.getRows()
    let col = x.getCols()
    unsafe { c_area(x.ptr, row, col, base, stacked) }
}

public func testArea1() {
    print("    - testArea1\n")
    let y_list = [[1.0, 3.0, 1.0, 2.0], [5.0, 2.0, 5.0, 6.0], [3.0, 7.0, 3.0, 1.0]]
    let Y = Matrix<Float64>.fromMatrix(y_list)
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    area(Y)
    title("Stacked")

    subplot(1, 2, 1)
    area(Y, stacked: false)
    title("Not stacked")
    save("./tests/imgs/area/area_1.svg", "svg")
    f.width(f.width() / 2)
    clear()
}

public func testArea2() {
    print("    - testArea2\n")
    let y_list = [[1.0, 3.0, 1.0, 2.0], [5.0, 2.0, 5.0, 6.0], [3.0, 7.0, 3.0, 1.0]]
    let Y = Matrix<Float64>.fromMatrix(y_list)
    let f = gcf()
    f.width(f.width() * 2)

    subplot(1, 2, 0)
    area(Y, base: -4.0)
    title("Stacked")

    subplot(1, 2, 1)
    area(Y, base: -4.0, stacked: false)
    title("Not stacked")
    save("./tests/imgs/area/area_2.svg", "svg")
    f.width(f.width() / 2)
    clear()
}

public func testArea() {
    print("  + testArea\n")
    testArea1()
    testArea2()
}