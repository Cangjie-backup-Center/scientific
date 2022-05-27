package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.apply
import linear.linspace

public func fplot3(fx: (Float64)->Float64, fy: (Float64)->Float64, 
                   fz: (Float64)->Float64, line_spec!:String = "") {
    let t: Vector<Float64> = linspace<Float64>(-5.0, 5.0, num: 500)
    let x = apply(t, fx)
    let y = apply(t, fy)
    let z = apply(t, fz)
    let handle = plot3(x, y, z, line_spec: line_spec)
    return handle
}

public func fplot3(fx: (Float64)->Float64, fy:  (Float64)->Float64, fz: (Float64)->Float64,
                    t_start: Float64, t_end: Float64, mesh_density!:Int64 = 500, line_spec!:String = "")
{
    let t = linspace<Float64>(t_start, t_end, num: mesh_density)
    let x = t.apply(fx)
    let y = t.apply(fy)
    let z = t.apply(fz)
    let handle = plot3(x, y, z, line_spec: line_spec)
    return handle
}

public func testFuncPlot3d1() {
    let f = fplot3(sin, cos, {t:Float64 => t})
    save("./tests/imgs/func_plot_3d/func_plot3d1.svg", "svg")
    clear()
}

public func testFuncPlot3d2() {
    let xt = { t:Float64 => exp(-t / 10.0) * sin(5.0 * t) }
    let yt = { t:Float64 => exp(-t / 10.0) * cos(5.0 * t) }
    let f = fplot3(xt, yt, {t:Float64 => t}, -10.0, 10.0)
    save("./tests/imgs/func_plot_3d/func_plot3d2.svg", "svg")
    clear()
}

public func testFuncPlot3d3() {
    let f = fplot3(sin, cos, {t:Float64 => t}, 0.0, 2.0 * PI64)
    hold(true)
    fplot3(sin, cos, {t:Float64 => t}, 2.0 * PI64, 4.0 * PI64, line_spec: "--or")
    fplot3(sin, cos, {t:Float64 => t}, 4.0 * PI64, 6.0 * PI64, line_spec: "-.*c")
    hold(false)
    save("./tests/imgs/func_plot_3d/func_plot3d3.svg", "svg")
    clear()
}

public func testFunctionPlot3d(){
    testFuncPlot3d1()
    testFuncPlot3d2()
    testFuncPlot3d3()
}