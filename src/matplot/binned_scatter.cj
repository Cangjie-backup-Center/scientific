package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace
import stats.random.*

foreign func c_binscatter(x: Int64, x_len: Int64, y: Int64, y_len: Int64): CPointer<Unit>

public class AxesObject {
    var ptr: Int64 = 0

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }
}

public func binscatter(x: Vector<Float64>, y: Vector<Float64>): AxesObject {
    let size = x.getSize()
    let handle = unsafe { c_binscatter(x.ptr, size, y.ptr, size) }
    return AxesObject(handle)
}

public func testBinScatter1() {
    func doublePlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * x + r.nextDouble()
    }
    let f = gcf()
    f.width(f.width() * 2)
    var m: Random = Random()
    m.setSeed(0)
    let x_reduced = randn(m, 1000, 0.0, 1.0)
    let y_reduced = x_reduced.apply(doublePlusRandom)

    subplot(1, 2, 0)
    scatter(x_reduced, y_reduced)
    title("Scatter plot (n=1000)")

    let x = randn(m, 1000000, 0.0, 1.0)
    let y = x.apply(doublePlusRandom)
    subplot(1, 2, 1)
    binscatter(x, y)
    axis(Tight)
    title("Binned Scatter plot (n=1000000)")

    save("./tests/imgs/bin_scatter/bin_scatter_1.svg", "svg")
    clear()
}

public func testBinnedScatter() {
    print("  + testBinnedScatter\n")
    testBinScatter1()
}
