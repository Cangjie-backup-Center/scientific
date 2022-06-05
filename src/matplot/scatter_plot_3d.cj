package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace
import stats.random.*

foreign func c_scatter3(
    x: CPointer<Float64>, x_len: Int64,
    y: CPointer<Float64>, y_len: Int64,
    z: CPointer<Float64>, z_len: Int64,
    line_spec: CString): CPointer<Unit>

foreign func c_scatter3_with_size(
    x: CPointer<Float64>, y: CPointer<Float64>,
    z: CPointer<Float64>, size: CPointer<Float64>,
    len: Int64, line_spec: CString): CPointer<Unit>

func scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, line_spec!:String = "") {
    let size = x.getSize()
    let handle = unsafe { c_scatter3(x.ptr, size, y.ptr, size, z.ptr, size, CString(line_spec)) }
    return Line(handle)
}

func scatter3(x: Vector<Float64>, y: Vector<Float64>, z: Vector<Float64>, sz: Vector<Float64>,
            line_spec!:String = "") {
    let size = x.getSize()
    let handle = unsafe { c_scatter3_with_size(x.ptr, y.ptr, z.ptr, sz.ptr, size, CString(line_spec)) }
    return Line(handle)
}

public func testScatter3Plot1() {
    func cosPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * cos(x) + r.nextDouble()
    }
    func sinPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * sin(x) + r.nextDouble()
    }
    let z = linspace<Float64>(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cosPlusRandom)
    let y = z.apply(sinPlusRandom)
    scatter3(x, y, z, line_spec: "filled")
    

    save("./tests/imgs/scatter3_plot/scatter3Plot_1.svg", "svg")
    clear()
}

public func testScatter3Plot2() {
    func cosPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * cos(x) + r.nextDouble()
    }
    func sinPlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * sin(x) + r.nextDouble()
    }
    let sz = linspace<Float64>(2.0, 16.0, num: 250)
    let z = linspace<Float64>(0.0, 4.0 * PI64, num: 250)
    let x = z.apply(cosPlusRandom)
    let y = z.apply(sinPlusRandom)
    scatter3(x, y, z, sz)
    

    save("./tests/imgs/scatter3_plot/scatter3Plot_2.svg", "svg")
    clear()
}



public func testScatter3Plot() {
    print("  + testScatter3Plot\n")
    // testScatter3Plot1()
    // testScatter3Plot2()
    // testScatter3Plot3()
}