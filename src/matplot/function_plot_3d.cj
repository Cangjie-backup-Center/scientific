package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

public func fplot3(fx: (Float64)->Float64, fy:  (Float64)->Float64, 
                    fz: (Float64)->Float64, line_spec!:String = "")
{
    let t = linspace<Float64>(-5.0, 5.0, num: 500)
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

public func testFunctionPlot3d(){
    testFuncPlot3d1()
    // testFuncPlot3d2()
}