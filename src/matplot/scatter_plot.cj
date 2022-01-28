package matplot

from ffi import c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.linspace
import stats.random.*

foreign func c_scatter(x: Int64, x_len: Int64, y: Int64, y_len: Int64): CPointer<Unit>

external func scatter(x: Tensor<Float64>, y: Tensor<Float64>): Line {
    let size = x.getSize()
    let handle = unsafe { c_scatter(x.ptr, size, y.ptr, size) }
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
    save("./tests/imgs/scatter_plot/ScatterPlot_1.svg", "svg")
    clear()
}

external func testScatterPlot() {
    print("  + testScatterPlot1\n")
    testScatterPlot1()
}