package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.empty


// Note: The same api and data generate different figures with original docs, maybe 'heatmap' api changed.

foreign func c_heatmap(x: CPointer<Float64>, x_row: Int64, x_col: Int64): Unit

public func heatmap(data: Matrix<Float64>) {
    unsafe { c_heatmap(data.ptr, data.getRows(), data.getCols()) }
}

public func testHeatMap1() {
    let data = empty<Float64>(4, 3)
    data[0] = Vector<Float64>([45.0, 60.0, 32.0])
    data[1] = Vector<Float64>([43.0, 54.0, 76.0])
    data[2] = Vector<Float64>([32.0, 94.0, 68.0])
    data[3] = Vector<Float64>([23.0, 95.0, 58.0])

    heatmap(data)
    save("./tests/imgs/heatmap/heatmap_1.png", "png")
    clear()
}

public func testHeatMap2() {
    let data = empty<Float64>(4, 2)
    data[0] = Vector<Float64>([24.0, 10.0])
    data[1] = Vector<Float64>([10.0, 5.0])
    data[2] = Vector<Float64>([24.0, 16.0])
    data[3] = Vector<Float64>([8.0, 3.0])

    heatmap(data)
    title("Conut of SelfAssessedHealthStatus vs. Smoker")
    xticklabels(["false", "true"])
    yticklabels(["Excellent", "Fair", "Good", "Poor"])
    xlabel("Smoker")
    ylabel("SelfAssessedHealthStatus")

    save("./tests/imgs/heatmap/heatmap_2.png", "png")
    clear()
}

// Because all examples only use one api `heatmap`, so we only show 2 examples.
public func testHeatMap() {
    print("  + testHeatMap\n")
    testHeatMap1()
    testHeatMap2()
}
