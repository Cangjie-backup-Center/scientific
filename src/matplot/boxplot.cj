package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Tensor
import linear.randn

foreign func c_boxplot(x: Int64, x_len: Int64): CPointer<Unit>
foreign func c_boxplot_2d(x: Int64, row: Int64, col: Int64): CPointer<Unit>
foreign func c_box_style(box: Int64, style: CString): CPointer<Unit>

public class BoxChart {
    var ptr: Int64 = 0

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }

    public func box_style(style: BoxStyleOption) {
        this.ptr = unsafe { c_box_style(this.ptr, CString(style.toString())).getAddress() }
        return this
    }
}

public enum BoxStyleOption {
    | outline   // unfilled / dashed whiskers
    | filled    // filled / solid whiskers
    | violin    // show data distribution

    func toString(): String {
        return match (this) {
            case outline => "outline"
            case filled => "filled"
            case violin => "violin"
        }
    }
}

public func boxplot(x: Tensor<Float64>) {
    if (x.isVector()) {
        let size = x.getSize()
        let handle = unsafe { c_boxplot(x.ptr, size) }
        return BoxChart(handle)
    } else if (x.isMatrix()) {
        let row = x.getRows()
        let col = x.getCols()
        let handle = unsafe { c_boxplot_2d(x.ptr, row, col) }
        return BoxChart(handle)
    } else {
        throw IllegalArgumentException("hist: input must be a vector.")
    }
}

public func testBox1() {
    print("    - testBox1\n")
    let mpg = Tensor<Float64>.fromList([18.0, 15.0, 18.0, 16.0, 17.0, 
        15.0, 14.0, 14.0, 14.0, 15.0, 15.0, 14.0,
        15.0,   14.0,   24.0,   22.0, 18.0, 21.0, 27.0, 26.0,   25.0, 24.0, 25.0,   26.0,
        21.0,   10.0,   10.0,   11.0, 9.0,  28.0,   25.0, 25.0,   26.0, 27.0, 17.5, 16.0,
        15.5, 14.5, 22.0,   22.0, 24.0, 22.5, 29.0, 24.5, 29.0, 33.0, 20.0,   18.0,
        18.5, 17.5, 29.5, 32.0, 28.0, 26.5, 20.0, 13.0,   19.0, 19.0, 16.5, 16.5,
        13.0,   13.0,   13.0,   28.0, 27.0, 34.0,   31.0, 29.0,   27.0, 24.0, 23.0,   36.0,
        37.0,   31.0,   38.0,   36.0, 36.0, 36.0,   34.0, 38.0,   32.0, 38.0, 25.0,   38.0,
        26.0,   22.0,   32.0,   36.0, 27.0, 27.0,   44.0, 32.0,   28.0, 31.0])
    boxplot(mpg)
    xlabel("All Vehicles")
    ylabel("Miles per Gallon (MPG)")
    title("Miles per Gallon for All Vehicles")

    save("./tests/imgs/boxplot/boxchart_1.svg", "svg")
    clear()
}

//Tensor<Cstring>???
public func testBox2() {
    
}

public func testBox3() {
    var m: Random = Random()
    m.setSeed(0)
    let x = randn(m, 25, 100, 0.0, 1.0)

    subplot(2,1,0)
    boxplot(x)

    subplot(2,1,1)
    let box = boxplot(x)
    box.box_style(outline)

    save("./tests/imgs/boxplot/boxchart_3.svg", "svg")
    clear()
}

public func testBoxChart() {
    print("  + testBoxChart\n")
    testBox1()
    testBox2()
    testBox3()
}
