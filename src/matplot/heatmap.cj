package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.empty
import linear.linspace


// Note: The same api and data generate different figures with original docs, maybe 'heatmap' api changed.

foreign func c_heatmap(x: CPointer<Float64>, x_row: Int64, x_col: Int64): CPointer<Unit>
foreign func c_normalization(ptr: CPointer<Unit>, str_color_normalization: CString): Unit

public func heatmap(data: Matrix<Float64>): MatplotMatrix {
    let handle = unsafe { c_heatmap(data.ptr, data.getRows(), data.getCols()) }
    return MatplotMatrix(handle)
}

public enum color_normalization {
    | none
    | rows
    | columns

    func toString(): String {
        return match (this) {
            case none => "none"
            case rows => "rows"
            case columns => "columns"
        }
    }
}

public class MatplotMatrix {
    var ptr: CPointer<Unit>

    /* Input is a pointer to matplot::matrix. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func normalization (color_normalization: color_normalization): Unit {
        unsafe { c_normalization(this.ptr, CString(color_normalization.toString())) }
    }
}

public func testHeatMap1() {
    let data = empty<Float64>(4, 3)
    data[0] = vector<Float64>([45.0, 60.0, 32.0])
    data[1] = vector<Float64>([43.0, 54.0, 76.0])
    data[2] = vector<Float64>([32.0, 94.0, 68.0])
    data[3] = vector<Float64>([23.0, 95.0, 58.0])
    
    heatmap(data)
    save("./tests/imgs/heatmap/heatmap_1.png", "png")
    clear()
}

public func testHeatMap2() {
    let data = empty<Float64>(4, 2)
    data[0] = vector<Float64>([24.0, 10.0])
    data[1] = vector<Float64>([10.0, 5.0])
    data[2] = vector<Float64>([24.0, 16.0])
    data[3] = vector<Float64>([8.0, 3.0])

    heatmap(data)
    title("Conut of SelfAssessedHealthStatus vs. Smoker")
    let ax = gca()
    xticklabels(["false", "true"])
    yticklabels(["Excellent", "Fair", "Good", "Poor"])
    xlabel("Smoker")
    ylabel("SelfAssessedHealthStatus")

    save("./tests/imgs/heatmap/heatmap_2.png", "png")
    clear()
}

public func testHeatMap3() {
    let data = empty<Float64>(4, 2)
    data[0] = vector<Float64>([38.46, 39.0])
    data[1] = vector<Float64>([39.7, 36.2])
    data[2] = vector<Float64>([38.13, 38.88])
    data[3] = vector<Float64>([33.88, 43.0])

    heatmap(data)
    title("Mean of Age")
    xticklabels(["false", "true"])
    yticklabels(["Excellent", "Fair", "Good", "Poor"])
    xlabel("Smoker")
    ylabel("SelfAssessedHealthStatus")

    save("./tests/imgs/heatmap/heatmap_3.png", "png")
    clear()
}

public func testHeatMap4() {
    let data = empty<Float64>(4, 3)
    data[0] = vector<Float64>([45.0, 60.0, 32.0])
    data[1] = vector<Float64>([43.0, 54.0, 76.0])
    data[2] = vector<Float64>([32.0, 94.0, 68.0])
    data[3] = vector<Float64>([23.0, 95.0, 58.0])

    heatmap(data)
    title("T-Shirt Orders")
    xticklabels(["Small", "Medium", "Large"])
    yticklabels(["Green", "Red", "Blue", "Gray"])
    xlabel("Sizes")
    ylabel("Colors")

    save("./tests/imgs/heatmap/heatmap_4.png", "png")
    clear()
}

public func testHeatMap5() {
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)
    save("./tests/imgs/heatmap/heatmap_5.png", "png")
    clear()
}

public func testHeatMap6() {
    print("  + testHeatMap6\n")
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data).normalization(color_normalization.columns)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)
    save("./tests/imgs/heatmap/heatmap_6.png", "png")
    clear()
}

public func testHeatMap7() {
    print("  + testHeatMap7\n")
    let data = empty<Float64>(10, 5)
    data[0] = vector<Float64>([12.0, 135.0, 20.0, 0.0, 127.0])
    data[1] = vector<Float64>([0.0, 1.0, 0.0, 0.0, 1.0])
    data[2] = vector<Float64>([19.0, 31.0, 81.0, 8.0, 49.0])
    data[3] = vector<Float64>([9.0, 18.0, 42.0, 2.0, 85.0])
    data[4] = vector<Float64>([0.0, 5.0, 3.0, 0.0, 17.0])
    data[5] = vector<Float64>([31.0, 143.0, 135.0, 6.0, 23.0])
    data[6] = vector<Float64>([32.0, 102.0, 54.0, 6.0, 7.0])
    data[7] = vector<Float64>([5.0, 11.0, 4.0, 0.0, 4.0])
    data[8] = vector<Float64>([16.0, 41.0, 13.0, 3.0, 22.0])
    data[9] = vector<Float64>([18.0, 70.0, 37.0, 1.0, 19.0])

    heatmap(data).normalization(color_normalization.rows)
    title("Count of Cause vs. Region")
    let ax = gca()
    xticklabels(["MidWest", "NorthEast", "SouthEast", "SouthWest", "West"])
    yticklabels(["Attack", "Earthquake", "Energy emergency", "Equipment fault", "Fire",
         "Severe Storm", "Thunder Storm", "Unknown", "Wind", "Winter Storm"])
    xlabel("Region")
    ylabel("Cause")
    var w = ax.width()
    ax.width(w * 0.85)
    ax.x_origin(ax.x_origin() + w * 0.1)
    save("./tests/imgs/heatmap/heatmap_7.png", "png")
    clear()
}

// Because all examples only use one api `heatmap`, so we only show 2 examples.
public func testHeatMap() {
    print("  + testHeatMap\n")
    testHeatMap1()
    testHeatMap2()
    testHeatMap3()
    testHeatMap4()
    testHeatMap5()
    testHeatMap6()
    testHeatMap7()
}
