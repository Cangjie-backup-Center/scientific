package matplot

from std import ffi.c.*
from std import math.*
import numbers.Number
import linear.Vector
import linear.linspace

foreign func c_polarhistogram(theta: CPointer<Float64>, theta_len: Int64, nbins: Int64):CPointer<Unit>

public func polarhistogram(theta: Vector<Float64>, nbins: Int64) {
    let size = theta.size()
    let handle = unsafe { c_polarhistogram(theta.ptr, size, nbins) }
    return Histogram(handle)
}

public func testPolarHist1() {
    let theta = vector<Float64>([0.1, 1.1, 5.4, 3.4, 2.3, 4.5, 3.2, 3.4, 5.6, 2.3, 2.1, 3.5, 0.6, 6.1])
    polarhistogram(theta, 6)

    save("./tests/imgs/polar_hist/polarHist_1.svg", "svg")
    clear()
}

public func testPolarHist() {
    testPolarHist1()
}