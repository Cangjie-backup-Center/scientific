package scientific.matplot

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*
import scientific.stats.random.*
import scientific.stats.normal.*

/* Type for x and y: Float64 */
foreign func c_semilogx(
    x: CPointer<Unit>, x_len: Int64,
    y: CPointer<Unit>, y_len: Int64, line_spec: CString): CPointer<Unit>

foreign func c_semilogy(
    x: CPointer<Unit>, x_len: Int64,
    y: CPointer<Unit>, y_len: Int64, line_spec: CString): CPointer<Unit>

public func semilogx(x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line {
    let size = x.size()
    var cstr_line_spec = unsafe { LibC.mallocCString(line_spec) }
    let handle = unsafe { c_semilogx(x.ptr, size, y.ptr, size, cstr_line_spec) }
    unsafe { LibC.free(cstr_line_spec) }
    return Line(handle)
}

public func semilogy(x: Vector<Float64>, y: Vector<Float64>, line_spec!:String = ""): Line {
    let size = x.size()
    var cstr_line_spec = unsafe { LibC.mallocCString(line_spec) }
    let handle = unsafe { c_semilogy(x.ptr, size, y.ptr, size, cstr_line_spec) }
    unsafe { LibC.free(cstr_line_spec) }
    return Line(handle)
}

public func testSemiLogPlot1() {
    print("    - testSemiLogPlot1\n")

    let x = linspace<Float64>(0.01, 1000.0, num:1001)
    let y = x.apply({t => log(t)})
    semilogx(x, y)

    save("./tests/imgs/semilog_plot/semilogx_1.svg", "svg")
    clear()
}

public func testSemiLogPlot2() {
    print("    - testSemiLogPlot2\n")

    let x = linspace<Float64>(0.0, 10.0, num:101)
    let y = x.apply({t => exp(t)})
    semilogy(x, y)

    save("./tests/imgs/semilog_plot/semilogy_1.svg", "svg")
    clear()
}

public func testSemiLogPlot() {
    print("  + testLogLogPlot\n")
    testSemiLogPlot1()
    testSemiLogPlot2()
}