package scientific.matplot

import std.io.*
import std.fs.*

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*
import scientific.stats.random.Random
import scientific.stats.normal.*
import scientific.stats.continuous.*
import scientific.stats.discrete.*

/* Type for x, vals, edges: Float64 */
foreign func c_hist(
    x: CPointer<Unit>, x_len: Int64, binning_algorithm: CString, normalization: CString): CPointer<Unit>
foreign func c_hist_n_bins(
    x: CPointer<Unit>, x_len: Int64, n_bins: Int64): CPointer<Unit>
foreign func c_hist_edges(
    x: CPointer<Unit>, x_len: Int64, edges: CPointer<Unit>, edges_len: Int64): CPointer<Unit>
foreign func c_hist_categories(
    data: CPointer<CString>, data_len: Int64): CPointer<Unit>

foreign func c_hist_get_num_bins(ptr: CPointer<Unit>): Int64
foreign func c_hist_get_values(ptr: CPointer<Unit>, vals: CPointer<Unit>): Unit
foreign func c_hist_get_bin_edges(ptr: CPointer<Unit>, edges: CPointer<Unit>): Unit
foreign func c_hist_face_color(ptr: CPointer<Unit>, fc: CString): CPointer<Unit>
foreign func c_hist_face_color_c4(ptr: CPointer<Unit>, r: Float32, g: Float32, b: Float32, a: Float32): CPointer<Unit>
foreign func c_hist_edge_color(ptr: CPointer<Unit>, fc: CString): CPointer<Unit>
foreign func c_hist_face_alpha(ptr: CPointer<Unit>, alpha: Float32): CPointer<Unit>
foreign func c_hist_stairs_only(ptr: CPointer<Unit>, v: Bool): CPointer<Unit>

foreign func c_hist_set_num_bins(ptr: CPointer<Unit>, n_bins: Int64): CPointer<Unit>
foreign func c_hist_set_bin_width(ptr: CPointer<Unit>, width: Float64): CPointer<Unit>
foreign func c_hist_set_bar_width(ptr: CPointer<Unit>, width: Float32): CPointer<Unit>
foreign func c_hist_set_bin_edges(ptr: CPointer<Unit>, edges: CPointer<Unit>, edges_len: Int64): CPointer<Unit>
foreign func c_hist_set_normalization(ptr: CPointer<Unit>, normalization: CString): CPointer<Unit>

public class Histogram {
    var ptr: CPointer<Unit> = CPointer<Unit>()

    /* Input is a pointer to matplot::histogram. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr
    }

    public func face_color(fc: String): Histogram {
        var cstr_fc = unsafe { LibC.mallocCString(fc) }
        this.ptr = unsafe { c_hist_face_color(this.ptr, cstr_fc) }
        unsafe { LibC.free(cstr_fc) }
        return this
    }

    public func face_color(r: Float32, g: Float32, b: Float32, a: Float32): Histogram {
        this.ptr = unsafe { c_hist_face_color_c4(this.ptr, r, g, b, a) }
        return this
    }

    public func edge_color(fc: String): Histogram {
        var cstr_fc = unsafe { LibC.mallocCString(fc) }
        this.ptr = unsafe { c_hist_edge_color(this.ptr, cstr_fc) }
        unsafe { LibC.free(cstr_fc) }
        return this
    }

    public func face_alpha(alpha: Float32): Histogram {
        this.ptr = unsafe { c_hist_face_alpha(this.ptr, alpha) }
        return this
    }

    public func stairs_only(v: Bool): Histogram {
        this.ptr = unsafe { c_hist_stairs_only(this.ptr, v) }
        return this
    }

    public func bin_width(width: Float64): Histogram {
        this.ptr = unsafe { c_hist_set_bin_width(this.ptr, width) }
        return this
    }

    public func bar_width(width: Float32): Histogram {
        this.ptr = unsafe { c_hist_set_bar_width(this.ptr, width) }
        return this
    }

    public func num_bins(): Int64 {
        return unsafe { c_hist_get_num_bins(this.ptr) }
    }

    public func num_bins(n_bins: Int64): Histogram {
        this.ptr = unsafe { c_hist_set_num_bins(this.ptr, n_bins) }
        return this
    }

    public func values(): Vector<Float64> {
        let size = this.num_bins()
        let res = empty<Float64>(size)
        unsafe { c_hist_get_values(this.ptr, res.ptr) }
        return res
    }

    public func bin_edges(): Vector<Float64> {
        let size = this.num_bins()
        let res = empty<Float64>(size + 1)
        unsafe { c_hist_get_bin_edges(this.ptr, res.ptr) }
        return res
    }

    public func bin_edges(edges: Vector<Float64>): Histogram {
        let edges_len = edges.size()
        unsafe { c_hist_set_bin_edges(this.ptr, edges.ptr, edges_len) }
        return this
    }

    public func normalization(norm: Normalization): Histogram {
        var cstr_norm = unsafe { LibC.mallocCString(norm.toString()) }
        this.ptr = unsafe { c_hist_set_normalization(this.ptr, cstr_norm) }
        unsafe { LibC.free(cstr_norm) }
        return this
    }
}


public enum BinningAlgorithm {
    | Automatic
    | Scott
    | FD
    | Integers
    | Sturges
    | Sqrt

    func toString(): String {
        return match (this) {
            case Automatic => "automatic"
            case Scott => "scott"
            case FD => "fd"
            case Integers => "integers"
            case Sturges => "sturges"
            case Sqrt => "sqrt"
        }
    }
}

public enum Normalization {
    | Count
    | CountDensity
    | CumulativeCount
    | Probability
    | Pdf
    | Cdf

    func toString(): String {
        return match (this) {
            case Count => "count"
            case CountDensity => "count_density"
            case CumulativeCount => "cumulative_count"
            case Probability => "probability"
            case Pdf => "pdf"
            case Cdf => "cdf"
        }
    }
}

public func hist(x: Vector<Float64>, algorithm!:BinningAlgorithm = Automatic,
                 normalization_alg!:Normalization = Count) {
    let size = x.size()
    var cstr_normalization = unsafe { LibC.mallocCString(normalization_alg.toString()) }
    var cstr_alogorithm = unsafe { LibC.mallocCString(algorithm.toString()) }
    let handle = unsafe { c_hist(x.ptr, size, cstr_alogorithm, cstr_normalization) }
    unsafe { LibC.free(cstr_normalization) }
    unsafe { LibC.free(cstr_alogorithm) }
    return Histogram(handle)
}

public func hist(x: Vector<Float64>, n_bins!: Int64) {
    let size = x.size()
    let handle = unsafe { c_hist_n_bins(x.ptr, size, n_bins) }
    return Histogram(handle)
}

public func hist(x: Vector<Float64>, edges!: Vector<Float64>) {
    let x_len = x.size()
    let edges_len = edges.size()
    let handle = unsafe { c_hist_edges(x.ptr, x_len, edges.ptr, edges_len) }
    return Histogram(handle)
}

public func hist_categories(data: Array<String>) {
    var data_ptr = unsafe { CPointer<CString>(malloc(UIntNative(8 * data.size))) }
    for (i in 0..data.size) {
        var cstr_date = unsafe { LibC.mallocCString(data[i]) }
        unsafe { data_ptr.write(i, cstr_date) }
        unsafe { LibC.free(cstr_date)}
    }
    let handle = unsafe { c_hist_categories(data_ptr, data.size) }
    return Histogram(handle)
}

@Test
public class TestHist {
    // @TestCase
    func testHist1(): Unit {
        var m: Random = Random(0)
        let x = randn(m, 10000, 0.0, 1.0)
        var h1 = hist(x)
        save("./tests/imgs/histogram/histogram_1.svg", "svg")
        clear()
    }

    // @TestCase
    func testHist2(): Unit {
        var m: Random = Random(0)
        let x = randn(m, 10000, 0.0, 1.0)

        subplot(2, 3, 0)
        hist(x, algorithm:BinningAlgorithm.Automatic)
        title("Automatic binning")

        subplot(2, 3, 1)
        hist(x, algorithm:Scott)
        title("Scott's rule")

        subplot(2, 3, 2)
        hist(x, algorithm:FD)
        title("Freedman-Diaconis rule")

        subplot(2, 3, 3)
        hist(x, algorithm:Integers)
        title("Integers rule")

        subplot(2, 3, 4)
        hist(x, algorithm:Sturges)
        title("Sturges' rule")

        subplot(2, 3, 5)
        hist(x, algorithm:Sqrt)
        title("Square root rule")

        save("./tests/imgs/histogram/histogram_2.svg", "svg")
        clear()
    }

    // @TestCase
    func testHist3(): Unit {
        var m: Random = Random(0)
        let x = randn(m, 10000, 0.0, 1.0)
        
        subplot(2, 3, 0)
        hist(x, normalization_alg:Count)
        title("Count (c_i)")

        subplot(2, 3, 1)
        hist(x, normalization_alg:Probability)
        title("Probability (c_i/N)")

        subplot(2, 3, 2)
        hist(x, normalization_alg:CumulativeCount)
        title("Cummulative count (∑_{j=1}^i c_j)")

        subplot(2, 3, 3)
        hist(x, normalization_alg:CountDensity)
        title("Count density (c_i/w_i)")

        subplot(2, 3, 4)
        hist(x, normalization_alg:Pdf)
        title("PDF (c_i/(N w_i))")

        subplot(2, 3, 5)
        hist(x, normalization_alg:Cdf)
        title("CDF (∑_{j=1}^i c_j/N)")

        save("./tests/imgs/histogram/histogram_3.svg", "svg")
        clear()
    }

    // @TestCase
    func testTruncNormal(): Unit {
        var m: Random = Random(0)

        let x1 = randn_trunc(m, 10000, 0.0, 1.0, -1.0, 1.0)
        let pdfx1 = linspace<Float64>(-1.0, 1.0)
        let pdfy1 = pdfx1.apply({ x => truncNormalPDF(x, 0.0, 1.0, -1.0, 1.0) })
        subplot(2, 2, 0)
        hist(x1, normalization_alg:Pdf)
        hold(true)
        plot(pdfx1, pdfy1).line_width(2.0)
        title("μ = 0, σ = 1, [-1, 1]")

        let x2 = randn_trunc(m, 10000, 0.0, 1.0, -2.0, 2.0)
        let pdfx2 = linspace<Float64>(-2.0, 2.0)
        let pdfy2 = pdfx2.apply({ x => truncNormalPDF(x, 0.0, 1.0, -2.0, 2.0) })
        subplot(2, 2, 1)
        hist(x2, normalization_alg:Pdf)
        hold(true)
        plot(pdfx2, pdfy2).line_width(2.0)
        title("μ = 0, σ = 1, [-2, 2]")

        let x3 = randn_trunc(m, 10000, 5.0, 5.0, 0.0, 15.0)
        let pdfx3 = linspace<Float64>(0.0, 15.0)
        let pdfy3 = pdfx3.apply({ x => truncNormalPDF(x, 5.0, 5.0, 0.0, 15.0) })
        subplot(2, 2, 2)
        hist(x3, normalization_alg:Pdf)
        hold(true)
        plot(pdfx3, pdfy3).line_width(2.0)
        title("μ = 5, σ = 5, [0, 15]")

        let x4 = randn_trunc(m, 10000, -5.0, 5.0, -15.0, 0.0)
        let pdfx4 = linspace<Float64>(-15.0, 0.0)
        let pdfy4 = pdfx4.apply({ x => truncNormalPDF(x, -5.0, 5.0, -15.0, 0.0) })
        subplot(2, 2, 3)
        hist(x4, normalization_alg:Pdf)
        hold(true)
        plot(pdfx4, pdfy4).line_width(2.0)
        title("μ = -5, σ = 5, [-15, 0]")

        save("./tests/imgs/histogram/trunc_normal.svg", "svg")
        clear()
    }

    // @TestCase
    func testDistrib1(): Unit {
        var m: Random = Random(0)

        let x1 = empty<Float64>(10000)
        for (i in 0..10000) {
            x1[i] = Float64(betaSample(m, 2.0, 5.0))
        }
        let pdfx1 = linspace<Float64>(0.0, 1.0)
        let pdfy1 = pdfx1.apply({ x => betaPDF(x, 2.0, 5.0) })
        subplot(2, 3, 0)
        hist(x1, normalization_alg:Pdf)
        hold(true)
        plot(pdfx1, pdfy1).line_width(2.0)
        title("beta: α = 2.0, β = 5.0")


        let x2 = empty<Float64>(10000)
        for (i in 0..10000) {
            x2[i] = cauchySample(m, 0.0, 1.0)
            if (x2[i] < -20.0) {
                x2[i] = -20.0
            }
            if (x2[i] > 20.0) {
                x2[i] = 20.0
            }
        }
        let pdfx2 = linspace<Float64>(-20.0, 20.0)
        let pdfy2 = pdfx2.apply({ x => cauchyPDF(x, 0.0, 1.0) })
        subplot(2, 3, 1)
        hist(x2, normalization_alg:Pdf)
        hold(true)
        plot(pdfx2, pdfy2).line_width(2.0)
        title("cauchy: t = 0, s = 1")


        let x3 = empty<Float64>(10000)
        for (i in 0..10000) {
            x3[i] = Float64(chisqSample(m, 5.0))
            if (x3[i] > 20.0) {
                x3[i] = 20.0
            }
        }
        let pdfx3 = linspace<Float64>(0.0, 20.0)
        let pdfy3 = pdfx3.apply({ x => chisqPDF(5.0, x) })
        subplot(2, 3, 2)
        hist(x3, normalization_alg:Pdf)
        hold(true)
        plot(pdfx3, pdfy3).line_width(2.0)
        title("chi: df = 5.0")


        let x4 = empty<Float64>(10000)
        for (i in 0..10000) {
            x4[i] = Float64(erlangSample(m, 7, beta:0.5))
        }
        let pdfx4 = linspace<Float64>(0.0, 8.0)
        let pdfy4 = pdfx4.apply({ x => erlangPDF(x, 7, beta:0.5) })
        subplot(2, 3, 3)
        hist(x4, normalization_alg:Pdf)
        hold(true)
        plot(pdfx4, pdfy4).line_width(2.0)
        title("erlang: m = 7, beta = 0.5")

        
        let x5 = empty<Float64>(10000)
        for (i in 0..10000) {
            x5[i] = Float64(exponentialSample(m, 2.0))
        }
        let pdfx5 = linspace<Float64>(0.0, 4.0)
        let pdfy5 = pdfx5.apply({ x => exponentialPDF(x, 2.0) })
        subplot(2, 3, 4)
        hist(x5, normalization_alg:Pdf)
        hold(true)
        plot(pdfx5, pdfy5).line_width(2.0)
        title("exponential: lambda = 2.0")


        let x6 = empty<Float64>(10000)
        for (i in 0..10000) {
            x6[i] = Float64(gamSample(m, 7.5))
        }
        let pdfx6 = linspace<Float64>(0.0, 20.0)
        let pdfy6 = pdfx6.apply({ x => gammaPDF(x, 7.5) })
        subplot(2, 3, 5)
        hist(x6, normalization_alg:Pdf)
        hold(true)
        plot(pdfx6, pdfy6).line_width(2.0)
        title("gamma: alpha = 7.5, thita = 1.0")

        save("./tests/imgs/histogram/distributions1.svg", "svg")
        clear()
    } 

    // @TestCase
    func testDistrib2(): Unit {
        var m: Random = Random(0)
    
        let x1 = empty<Float64>(10000)
        for (i in 0..10000) {
            x1[i] = Float64(laplaceSample(m, 4.0, 0.0))
            if (x1[i] > 20.0) {
                x1[i] = 20.0
            }
            if (x1[i] < -20.0) {
                x1[i] = -20.0
            }
        }

        let pdfx1 = linspace<Float64>(-20.0, 20.0)
        let pdfy1 = pdfx1.apply({ x => laplacePDF(x, 4.0, 0.0) })
        subplot(2, 3, 0)
        hist(x1, normalization_alg:Pdf)
        hold(true)
        plot(pdfx1, pdfy1).line_width(2.0)
        title("laplace: lambda = 4.0, mu = 0.0")


        let x2 = empty<Float64>(10000)
        for (i in 0..10000) {
            x2[i] = lognormalSample(m, 1.0)
            if (x2[i] > 15.0) {
                x2[i] = 15.0
            }
        }
        let pdfx2 = linspace<Float64>(0.0, 5.0)
        let pdfy2 = pdfx2.apply({ x => lognormalPDF(x, 1.0) })
        subplot(2, 3, 1)
        hist(x2, normalization_alg:Pdf)
        hold(true)
        plot(pdfx2, pdfy2).line_width(2.0)
        title("lognormal: mu = 0.0, sigma = 1.0")


        let x3 = empty<Float64>(10000)
        for (i in 0..10000) {
            x3[i] = Float64(rayleighSample(m))
        }
        let pdfx3 = linspace<Float64>(0.0, 3.0)
        let pdfy3 = pdfx3.apply({ x => rayleighPDF(x) })
        subplot(2, 3, 2)
        hist(x3, normalization_alg:Pdf)
        hold(true)
        plot(pdfx3, pdfy3).line_width(2.0)
        title("rayleigh")


        let x4 = empty<Float64>(10000)
        for (i in 0..10000) {
            x4[i] = Float64(binomSample(m, 0.2, 40))
        }
        let pdfx4 = linspace<Float64>(0.0, 40.0, num: 40)
        let pdfy4 = pdfx4.apply({ x => binomPDF(Int64(x), 40, 0.2) })
        subplot(2, 3, 3)
        hist(x4, normalization_alg:Pdf)
        hold(true)
        plot(pdfx4, pdfy4).line_width(2.0)
        title("binom: n = 40, p = 0.2")

        
        let x5 = empty<Float64>(10000)
        for (i in 0..10000) {
            x5[i] = Float64(geomSample(m, 0.2))
            if (x5[i] > 25.0) {
                x5[i] = 25.0
            }
        }
        let pdfx5 = linspace<Float64>(0.0, 20.0, num: 20)
        let pdfy5 = pdfx5.apply({ x => geomPDF(0.2, Int64(x)) })
        subplot(2, 3, 4)
        hist(x5, normalization_alg:Pdf)
        hold(true)
        plot(pdfx5, pdfy5).line_width(2.0)
        title("geom: p = 0.2")


        let x6 = empty<Float64>(10000)
        for (i in 0..10000) {
            x6[i] = Float64(poissonSample(m, 5.0))
        }
        let pdfx6 = linspace<Float64>(0.0, 20.0, num: 20)
        let pdfy6 = pdfx6.apply({ x => poissonPDF(Int64(x), 5.0) })
        subplot(2, 3, 5)
        hist(x6, normalization_alg:Pdf)
        hold(true)
        plot(pdfx6, pdfy6).line_width(2.0)
        title("poisson: lambda = 5.0")

        save("./tests/imgs/histogram/distributions2.svg", "svg")
        clear()
    }
}

func testHist4(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 1000, 0.0, 1.0)
    let num_bins = 25
    let handle = hist(x, n_bins: num_bins)
    let expected_values = vector<Float64>([
        1.0, 1.0, 4.0, 1.0, 16.0, 16.0, 35.0, 54.0, 65.0,
        85.0, 112.0, 113.0, 106.0, 97.0, 80.0, 57.0, 59.0,
        41.0, 28.0, 17.0, 7.0, 1.0, 1.0, 2.0, 1.0
    ])
    assertApproxEqual(handle.values(), expected_values)

    let expected_edges = vector<Float64>([
        -3.400000, -3.120000, -2.840000, -2.560000, -2.280000,
        -2.000000, -1.720000, -1.440000, -1.160000, -0.880000,
        -0.600000, -0.320000, -0.040000, 0.240000, 0.520000,
        0.800000, 1.080000, 1.360000, 1.640000, 1.920000,
        2.200000, 2.480000, 2.760000, 3.040000, 3.320000, 3.600000
    ])
    assertApproxEqual(handle.bin_edges(), expected_edges)

    save("./tests/imgs/histogram/histogram_4.png", "png")
    clear()
}

func testHist5(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 1000, 0.0, 1.0)
    let handle = hist(x)
    title(handle.num_bins().toString() + " bins")

    save("./tests/imgs/histogram/histogram_5.png", "png")
    clear()
}

func testHist6(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 10000, 0.0, 1.0)
    let edges = vector<Float64>([
        -10.0, -2.0, -1.75, -1.5, -1.25, -1.0,
        -0.75, -0.5, -0.25, 0.0, 0.25, 0.5, 0.75,
        1.0, 1.25, 1.5, 1.75, 2.0, 10.0
    ])
    hist(x, edges: edges).normalization(Normalization.CountDensity)

    save("./tests/imgs/histogram/histogram_6.png", "png")
    clear()
}

func testHist7(): Unit {
    let categories = [
        "no", "no", "yes", "yes", "yes", "no", "no",
        "no", "no", "undecided", "undecided", "yes", "no", "no",
        "no", "yes", "no", "yes", "no", "yes", "no",
        "no", "no", "yes", "yes", "yes", "yes"
    ]
    hist_categories(categories).bar_width(Float32(0.5))

    save("./tests/imgs/histogram/histogram_7.png", "png")
    clear()
}

func testHist8(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 10000, 0.0, 1.0)
    let handle = hist(x, normalization_alg:Normalization.Probability)
    assertApproxEqual(sum(handle.values()), 1.0)

    save("./tests/imgs/histogram/histogram_8.png", "png")
    clear()
}

func testHist9(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 2000, 0.0, 1.0)
    let y = randn(m, 5000, 1.0, 1.0)
    let handle1 = hist(x)
    hold(true)
    let handle2 = hist(y)
    handle1.normalization(Normalization.Probability)
    handle1.bin_width(0.25)
    handle2.normalization(Normalization.Probability)
    handle2.bin_width(0.25)

    save("./tests/imgs/histogram/histogram_9.png", "png")
    clear()
}

func testHist10(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 1000, 0.0, 1.0)
    let handle = hist(x)
    handle.num_bins(15)
    handle.bin_edges(vector([-3.0, -2.0, -1.0, 0.0, 1.0, 2.0, 3.0]))
    handle.face_color(0.0, 0.0, 0.5, 0.5)
    handle.edge_color("r")

    save("./tests/imgs/histogram/histogram_10.png", "png")
    clear()
}

func testHist11(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 5000, 5.0, 2.0)
    let handle = hist(x)
    handle.normalization(Normalization.Pdf)
    hold(true)

    fplot({x => normalPDF(x, 5.0, 2.0)}, -5.0, 15.0).line_width(1.5)
    save("./tests/imgs/histogram/histogram_11.png", "png")
    clear()
}

func testHist12(): Unit {
    var m: Random = Random(0)
    let x = randn(m, 1000, 0.0, 1.0)
    let handle = hist(x)
    handle.num_bins(5)
    title(handle.num_bins().toString() + " bins")
    save("./tests/imgs/histogram/histogram_12.png", "png")
    clear()
}

public func testHist() {
    testHist4()
    testHist5()
    testHist6()
    testHist7()
    testHist8()
    testHist9()
    testHist10()
    testHist11()
    testHist12()
}