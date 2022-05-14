package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace

// TODO: how to use cpp api directly?

public func fplot(f: (Float64)->Float64, start: Float64, end: Float64,
                mesh_density!:Int64 = 500, line_spec!:String = "") {
    let x = linspace<Float64>(start, end, num: mesh_density)
    let y = x.apply(f)
    let handle = plot(x, y, line_spec: line_spec)
    return handle
}

public func testFuncPlot1() {
    let f = fplot({t:Float64 => sin(t)}, -10.0, 10.0, line_spec: "x--b")
    save("./tests/imgs/func_plot/func_plot1.svg", "svg")
    clear()
}


public func testFuntionPlot(){
    testFuncPlot1()
}