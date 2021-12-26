package matplot

import numbers.Number
import linear.Tensor
import linear.randn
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
