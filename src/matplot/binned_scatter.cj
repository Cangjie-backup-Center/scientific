package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace
import stats.random.*

foreign func c_binscatter(
    x: CPointer<Float64>, x_len: Int64, y: CPointer<Float64>, y_len: Int64): CPointer<Unit>
foreign func c_binscatter_algo_style(
    x: CPointer<Float64>, x_len: Int64, y: CPointer<Float64>, y_len: Int64, 
    binning_algorithm: CString, bin_scatter_style: CString): CPointer<Unit>

public class AxesObject {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }
}

// public func binscatter(x: Vector<Float64>, y: Vector<Float64>): AxesObject {
//     let size = x.getSize()
//     let handle = unsafe { c_binscatter(x.ptr, size, y.ptr, size) }
//     return AxesObject(handle)
// }

public func binscatter(
    x: Vector<Float64>, y: Vector<Float64>,
    binning_algorithm!:BinningAlgorithm = Automatic,
    bin_scatter_style!:BinScatterStyle = Automatic)
{
    let size = x.getSize()
    let handle = unsafe { c_binscatter_algo_style(x.ptr, size, y.ptr, size, 
                CString(binning_algorithm.toString()), CString(bin_scatter_style.toString())) }
    return AxesObject(handle)
}

public enum BinScatterStyle {
    | Automatic
    | Point_size
    | Point_alpha
    | Jitter
    | Point_colormap
    | Heatmap

    func toString(): String {
        return match (this) {
            case Automatic => "automatic"
            case Point_size => "point_size"
            case Point_alpha => "point_alpha"
            case Jitter => "jitter"
            case Point_colormap => "point_colormap"
            case Heatmap => "heatmap"
        }
    }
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

public func testBinScatter2() {
    func doublePlusRandom(x: Float64) {
        var r : Random = Random()
        r.setSeed()
        return 2.0 * x + r.nextDouble()
    }
    let f = gcf()
    f.width(f.width() * 2)
    f.x_position(200)
    f.y_position(100)
    var m: Random = Random()
    m.setSeed(0)
    let x = randn(m, 1000000, 0.0, 1.0)
    let y = x.apply(doublePlusRandom)
    let x_line = randn(m, 1000, 0.0, 1.0)
    let y_line = x_line.apply(doublePlusRandom)

    subplot(2,3,0)
    scatter(x_line, y_line)
    title("Scatter")

    subplot(2,3,1)
    binscatter(x, y, bin_scatter_style:Point_size)
    title("Bin Scatter: Point Size")

    subplot(2,3,2)
    binscatter(x, y, bin_scatter_style:Point_alpha)
    title("Bin Scatter: Point Alpha")

    subplot(2,3,3)
    binscatter(x, y, bin_scatter_style:Point_colormap)
    title("Bin Scatter: Point Colormap")

    subplot(2,3,4)
    binscatter(x, y, bin_scatter_style:Heatmap)
    title("Bin Scatter: Heatmap")

    subplot(2,3,5)
    binscatter(x, y, bin_scatter_style:Jitter)
    title("Bin Scatter: Jitter")

    save("./tests/imgs/bin_scatter/bin_scatter_2.svg", "svg")
    clear()
}

public func testBinnedScatter() {
    print("  + testBinnedScatter\n")
    testBinScatter1()
    testBinScatter2()
}
