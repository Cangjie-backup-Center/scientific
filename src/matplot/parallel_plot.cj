package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.Matrix
import linear.randn

foreign func c_parallelplot(x: CPointer<Float64>, x_row: Int64, x_col: Int64): Unit
foreign func c_parallelplot_color(x: CPointer<Float64>, x_row: Int64, x_col: Int64,
                                  color: CPointer<Float64>, col_size: Int64): Unit

public func parallelplot(x: Matrix<Float64>) {
    unsafe { c_parallelplot(x.ptr, x.getRows(), x.getCols()) }
}

public func parallelplot(x: Matrix<Float64>, color: Vector<Float64>) {
    unsafe { c_parallelplot_color(x.ptr, x.getRows(), x.getCols(), color.ptr, color.getSize()) }
}

func concat(left: Vector<Float64>, right: Vector<Float64>) {
    let lsz = left.getSize()
    let rsz = right.getSize()
    let sz = lsz + rsz
    let x = Vector<Float64>(sz)
    for (i in 0..sz) {
        if (i < lsz) {
            x[i] = left[i]
        }
        else {
            x[i] = right[i-lsz]
        }
    }
    return x
}

public func testParallelPlot1() {
    let x = Matrix<Float64>(3, 100)
    var r: Random = Random(0)
    let x0_l = randn(r, 50, 78.0, 100.0)
    let x0_r = randn(r, 50, 65.0, 91.0)
    x[0] = concat(x0_l, x0_r)
    let x1_l = Vector<Float64>(50, 1.0)
    let x1_r = Vector<Float64>(50, 0.0)
    x[1] = concat(x1_l, x1_r)
    let x2_l = randn(r, 50, 122.0, 140.0)
    let x2_r = randn(r, 50, 105.0, 131.0)
    x[2] = concat(x2_l, x2_r)

    parallelplot(x)
    // TODO: 
    // p.axis()[1].tick_values()
    // p.axis()[1].ticklabels()
    save("./tests/imgs/parallel_plot/parallel_plot1.svg", "svg")
    clear()
}

public func testParallelPlot2() {
    let x = Matrix<Float64>(4, 100)
    var r: Random = Random(0)
    let x0_l = randn(r, 50, 78.0, 200.0)
    let x0_r = randn(r, 50, 65.0, 91.0)
    x[0] = concat(x0_l, x0_r)
    let x1_l = Vector<Float64>(50, 1.0)
    let x1_r = Vector<Float64>(50, 0.0)
    x[1] = concat(x1_l, x1_r)
    let x2_l = randn(r, 50, 122.0, 140.0)
    let x2_r = randn(r, 50, 105.0, 131.0)
    x[2] = concat(x2_l, x2_r)
    let x3_l = Vector<Float64>(25, 3.0)
    let x3_m = Vector<Float64>(50, 1.0)
    let x3_r = Vector<Float64>(25, 2.0)
    let x3_ll = concat(x3_l, x3_m)
    x[3] = concat(x3_ll, x3_r)

    parallelplot(x, x[3])
    save("./tests/imgs/parallel_plot/parallel_plot2.svg", "svg")
    clear()
}

public func testParallelPlot() {
    print("  + testParallelPlot\n")
    testParallelPlot1()
    testParallelPlot2()
}