package matplot

import numbers.Number
import linear.Tensor
import linear.randn
import linear.randn_trunc
import stats.random.Random

/* x is a pointer. */
foreign func c_hist(x: Int64, x_len: Int64, binning_algorithm: CString, normalization: CString): CPointer<Unit>


external class Histogram {
    var ptr: Int64 = 0

    /* Input is a pointer to matplot::histogram. */
    init(ptr: CPointer<Unit>) {
        this.ptr = ptr.getAddress()
    }
}


external enum BinningAlgorithm {
    | Automatic
    | Scott
    | FD
    | Integers
    | Sturges
    | Sqrt

    func toString(): String {
        return match (this) {
            case $Automatic => "automatic"
            case $Scott => "scott"
            case $FD => "fd"
            case $Integers => "integers"
            case $Sturges => "sturges"
            case $Sqrt => "sqrt"
        }
    }
}

external enum Normalization {
    | Count
    | CountDensity
    | CumulativeCount
    | Probability
    | Pdf
    | Cdf

    func toString(): String {
        return match (this) {
            case $Count => "count"
            case $CountDensity => "count_density"
            case $CumulativeCount => "cumulative_count"
            case $Probability => "probability"
            case $Pdf => "pdf"
            case $Cdf => "cdf"
        }
    }
}

external func hist(x: Tensor<Float64>, algorithm!:BinningAlgorithm = Automatic,
                   normalization_alg!:Normalization = Count) {
    if (!x.isVector()) {
        throw IllegalArgumentException("hist: input must be a vector.")
    }
    let size = x.getSize()
    let handle = unsafe { c_hist(x.ptr, size, CString(algorithm.toString()),
                                 CString(normalization_alg.toString())) }
    return Histogram(handle)
}

external func testHist1() {
    var m: Random = Random()
    m.setSeed(0)

    let x = randn(m, 10000, 0.0, 1.0)
    var h1 = hist(x)
    save("./tests/imgs/histogram/histogram_1.svg", "svg")
    clear()
}

external func testHist2() {
    var m: Random = Random()
    m.setSeed(0)

    let x = randn(m, 10000, 0.0, 1.0)
    
    subplot(2, 3, 0)
    hist(x, algorithm:Automatic)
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

external func testHist3() {
    var m: Random = Random()
    m.setSeed(0)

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

external func testTruncNormal() {
    var m: Random = Random()
    m.setSeed(0)

    let x1 = randn_trunc(m, 10000, 0.0, 1.0, -1.0, 1.0)
    subplot(2, 2, 0)
    hist(x1)
    title("μ = 0, σ = 1, [-1, 1]")

    let x2 = randn_trunc(m, 10000, 0.0, 1.0, -2.0, 2.0)
    subplot(2, 2, 1)
    hist(x2)
    title("μ = 0, σ = 1, [-2, 2]")

    let x3 = randn_trunc(m, 10000, 5.0, 5.0, 0.0, 15.0)
    subplot(2, 2, 2)
    hist(x3)
    title("μ = 5, σ = 5, [0, 15]")

    let x4 = randn_trunc(m, 10000, -5.0, 5.0, -15.0, 0.0)
    subplot(2, 2, 3)
    hist(x4)
    title("μ = -5, σ = 5, [-15, 0]")

    save("./tests/imgs/histogram/trunc_normal.svg", "svg")
    clear()
}
