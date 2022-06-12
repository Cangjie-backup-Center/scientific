package matplot

from std import ffi.c.*
from std import math.*
from std import collection.*

import numbers.Number
import linear.Vector
import linear.Matrix
import linear.randn

foreign func c_parallelplot(x: CPointer<Float64>, x_row: Int64, x_col: Int64): CPointer<Unit>
foreign func c_parallelplot_color(x: CPointer<Float64>, x_row: Int64, x_col: Int64,
                                  color: CPointer<Float64>, col_size: Int64): CPointer<Unit>

/* Input is ParallelLines, return an array of AxisType. */
foreign func c_parallel_lines_axis(plines: CPointer<Unit>): CPointer<CPointer<Unit>>

/* Input and output are AxisType. */
foreign func c_axis_type_tick_values(
    axis: CPointer<Unit>, tick_values: CPointer<Float64>, len: Int64): CPointer<Unit>
foreign func c_axis_type_ticklabels(
    axis: CPointer<Unit>, ticklabels: CPointer<CString>, len: Int64): CPointer<Unit>

public func parallelplot(x: Matrix<Float64>): ParallelLines {
    let handle = unsafe { c_parallelplot(x.ptr, x.getRows(), x.getCols()) }
    let pline = ParallelLines(handle)
    pline.num_axis = x.getRows()
    return pline
}

public func parallelplot(x: Matrix<Float64>, color: Vector<Float64>): ParallelLines {
    let handle = unsafe { c_parallelplot_color(x.ptr, x.getRows(), x.getCols(), color.ptr, color.getSize()) }
    let pline = ParallelLines(handle)
    pline.num_axis = x.getRows()
    return pline
}

public class AxisType {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func tick_values(tick_values: Vector<Float64>): AxisType {
        this.ptr = unsafe { c_axis_type_tick_values(this.ptr, tick_values.ptr, tick_values.getSize()) }
        return this
    }

    public func ticklabels(ticklabels: Array<String>): AxisType {
        let size = ticklabels.size()
        var a = unsafe { malloc(UIntNative(8 * size)) }
        var labels_ptr = CPointer<CString>(a)
        for (i in 0..size) {
            unsafe { labels_ptr.write(i, CString(ticklabels[i])) }
        }
        this.ptr = unsafe { c_axis_type_ticklabels(this.ptr, labels_ptr, size) }
        return this
    }
}

public class ParallelLines {
    var ptr: CPointer<Unit> = CPointer<Unit>()
    var num_axis: Int64 = 0

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func axis(): Array<AxisType> {
        let handles = unsafe { c_parallel_lines_axis(ptr) }
        let res = ArrayList<AxisType>()
        for (i in 0..num_axis) {
            res.append(AxisType(unsafe {handles.read(i)}))
        }
        return res.toArray()
    }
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
    let x0_l = rand(r, 50, 78.0, 100.0)
    let x0_r = rand(r, 50, 65.0, 91.0)
    x[0] = concat(x0_l, x0_r)
    let x1_l = Vector<Float64>(50, 1.0)
    let x1_r = Vector<Float64>(50, 0.0)
    x[1] = concat(x1_l, x1_r)
    let x2_l = rand(r, 50, 122.0, 140.0)
    let x2_r = rand(r, 50, 105.0, 131.0)
    x[2] = concat(x2_l, x2_r)

    let p: ParallelLines = parallelplot(x)

    xticks(Vector<Float64>([1.0, 2.0, 3.0]))
    xticklabels(["f_1", "f_2", "f_3"])

    p.axis()[1].tick_values(Vector<Float64>([0.0, 1.0]))
    p.axis()[1].ticklabels(["false", "true"])
    save("./tests/imgs/parallel_plot/parallel_plot1.svg", "svg")
    clear()
}

public func testParallelPlot2() {
    let x = Matrix<Float64>(4, 100)
    var r: Random = Random(0)
    let x0_l = rand(r, 50, 78.0, 200.0)
    let x0_r = rand(r, 50, 65.0, 91.0)
    x[0] = concat(x0_l, x0_r)
    let x1_l = Vector<Float64>(50, 1.0)
    let x1_r = Vector<Float64>(50, 0.0)
    x[1] = concat(x1_l, x1_r)
    let x2_l = rand(r, 50, 122.0, 140.0)
    let x2_r = rand(r, 50, 105.0, 131.0)
    x[2] = concat(x2_l, x2_r)
    let x3_l = Vector<Float64>(25, 3.0)
    let x3_m = Vector<Float64>(50, 1.0)
    let x3_r = Vector<Float64>(25, 2.0)
    let x3_ll = concat(x3_l, x3_m)
    x[3] = concat(x3_ll, x3_r)

    let p: ParallelLines = parallelplot(x, x[3])

    xticks(Vector<Float64>([1.0, 2.0, 3.0, 4.0]))
    xticklabels(["f_1", "f_2", "f_3", "f_4"])

    p.axis()[1].tick_values(Vector<Float64>([0.0, 1.0]))
    p.axis()[1].ticklabels(["false", "true"])

    p.axis()[3].tick_values(Vector<Float64>([1.0, 2.0, 3.0]))
    p.axis()[3].ticklabels(["low", "medium", "high"])
    save("./tests/imgs/parallel_plot/parallel_plot2.svg", "svg")
    clear()
}

public func testParallelPlot() {
    print("  + testParallelPlot\n")
    testParallelPlot1()
    testParallelPlot2()
}