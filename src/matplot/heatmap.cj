package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix

foreign func c_heatmap(x: CPointer<Float64>, x_row: Int64, x_col: Int64): Unit

public func heatmap(data: Matrix<Float64>) {
    unsafe { c_heatmap(data.ptr, data.getRows(), data.getCols()) }
}

public func testHeatMap1() {
    let data = Matrix<Float64>(4, 3)
    data[0] = Vector<Float64>([45.0, 60.0, 32.0])
    data[1] = Vector<Float64>([43.0, 54.0, 76.0])
    data[2] = Vector<Float64>([32.0, 94.0, 68.0])
    data[3] = Vector<Float64>([23.0, 95.0, 58.0])

    heatmap(data)
    save("./tests/imgs/heatmap/heatmap_1.svg", "svg")
    clear()
}

public func testHeatMap() {
    print("  + testHeatMap\n")
    testHeatMap1()
}
