package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace
import stats.random.*

foreign func c_scatter(x: Int64, x_len: Int64, y: Int64, y_len: Int64): CPointer<Unit>
foreign func c_scatter_with_size(x: Int64, x_len: Int64, y: Int64, y_len: Int64, sz: Int64, sz_len: Int64): CPointer<Unit>

external func scatter(x: Tensor<Float64>, y: Tensor<Float64>): Line {
    let size = x.getSize()
    let handle = unsafe { c_scatter(x.ptr, size, y.ptr, size) }
    return Line(handle)
}

external func scatter(x: Tensor<Float64>, y: Tensor<Float64>, sz: Tensor<Float64>): Line {
    let size = x.getSize()
    let handle = unsafe { c_scatter_with_size(x.ptr, size, y.ptr, size, sz.ptr, size) }
    return Line(handle)
}

external func testScatterPlot1() {
    print("    - testScatterPlot1\n")
    func cosPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return cos(x) + r.nextDouble()
    }
    let x = linspace<Float64>(0.0, 3.0 * PI64, num: 200)
    let y = x.apply(cosPlusRandom)
    scatter(x, y)
    save("./tests/imgs/scatter_plot/scatterPlot_1.svg", "svg")
    clear()
}

external func testScatterPlot2() {
    print("    - testScatterPlot2\n")
    func cosPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return cos(x) + r.nextDouble()
    }
    let x = linspace<Float64>(0.0, 3.0 * PI64, num: 200)
    let y = x.apply(cosPlusRandom)
    let c = linspace<Float64>(1.0, 10.0, num: 200)
    scatter(x, y, c)
    save("./tests/imgs/scatter_plot/scatterPlot_2.svg", "svg")
    clear()
}

external func testScatterPlot() {
    print("  + testScatterPlot1\n")
    testScatterPlot1()
    testScatterPlot2()
}