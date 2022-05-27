package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Matrix
import linear.linspace

/* x, y and z are pointers. Return pointer to matplot::line. */
foreign func c_fimplicit(x: Int64, y: Int64, z: Int64, row: Int64, col: Int64, line_spec: CString): CPointer<Unit>

public func fplot(f: (Float64)->Float64, start: Float64, end: Float64,
                mesh_density!:Int64 = 500, line_spec!:String = "") {
    let x = linspace<Float64>(start, end, num: mesh_density)
    let y = x.apply(f)
    let handle = plot(x, y, line_spec: line_spec)
    return handle
}

public func fplot(f: (Float64)->Float64, line_spec!:String = "") {
    let x = linspace<Float64>(-5.0, 5.0, num: 250)
    let y = x.apply(f)
    let handle = plot(x, y, line_spec: line_spec)
    return handle
}

public func fplot(fx: (Float64)->Float64, fy: (Float64)->Float64, start: Float64,
                    end: Float64, mesh_density!:Int64 = 500, line_spec!:String = "") {
    let t = linspace<Float64>(start, end, num: mesh_density)
    let x = t.apply(fx)
    let y = t.apply(fy)

    let handle = plot(x, y, line_spec: line_spec)
    return handle
}

public func fimplicit(f: (Float64, Float64)->Float64, startx!:Float64 = -5.0, endx!:Float64 = 5.0,
                      starty!:Float64 = -5.0, endy!:Float64 = 5.0, mesh_density!:Int64 = 100,
                      line_spec!:String = "") {
    let x = linspace<Float64>(startx, endx, num: mesh_density)
    let y = linspace<Float64>(starty, endy, num: mesh_density)
    let row = x.getSize()
    let col = y.getSize()
    let X = Matrix<Float64>(row, col)
    let Y = Matrix<Float64>(row, col)
    let Z = Matrix<Float64>(row, col)
    // Compute meshgrid
    for (i in 0..row) {
        for (j in 0..col) {
            X[(i,j)] = x[j]
            Y[(i,j)] = y[i]
            Z[(i,j)] = f(x[j], y[i])
        }
    }
    print("${row}\n")
    print("${col}\n")
    let handle = unsafe { c_fimplicit(X.ptr, Y.ptr, Z.ptr, row, col, CString(line_spec)) }
    return handle
}

public func testFuncPlot1() {
    fplot({t:Float64 => cos(t)}, -10.0, 10.0, line_spec: "o-r")
    hold(true)
    let f = fplot({t:Float64 => sin(t)}, -10.0, 10.0, line_spec: "x--b")
    save("./tests/imgs/func_plot/func_plot1.svg", "svg")
    clear()
}

public func testFuncPlot2() {
    fplot({t:Float64 => sin(2.0 * t)}, {t:Float64 => cos(3.0 * t)}, -1.0, 1.0)
    save("./tests/imgs/func_plot/func_plot2.svg", "svg")
    clear()
}

public func testFuncPlot2_t() {
    let t = linspace<Float64>(-1.0, 1.0, num: 500)
    let y = t.apply({t:Float64 => sin(2.0 * acos(t) / 3.0)})
    plot(t, y)
    save("./tests/imgs/func_plot/func_plot2_t.svg", "svg")
    clear()
}

public func testFuncPlot3() {
    fplot({t:Float64 => exp(t)}, -3.0, 0.0, line_spec: "b")
    hold(true)
    fplot(cos, 0.0, 3.0, line_spec: "b")
    hold(false)
    grid(true)
    save("./tests/imgs/func_plot/func_plot3.svg", "svg")
    clear()
}

public func testFuncPlot4() {

}

public func testFuntionPlot(){
    testFuncPlot1()
    testFuncPlot2()
    testFuncPlot2_t()
    testFuncPlot3()
    testFuncPlot4()
}

public func testFImplicitPlot1() {
    fimplicit({x:Float64, y:Float64 => pow(x, 2.0) - pow(y, 2.0) - 1.0})
    save("./tests/imgs/fimplicit_plot/fimplicit_plot1.svg", "svg")
    clear()
}

public func testFImplicitPlot() {
    testFImplicitPlot1()
}
