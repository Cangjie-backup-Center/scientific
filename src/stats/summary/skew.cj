package stats.summary

import numbers.Float
import numbers.assertApproxEqual
import linear.Tensor

external func skew<T>(a: Tensor<T>): T where T <: Float<T> {
    if (!a.isVector()) {
        throw IllegalArgumentException("skew: currently only support vectors.")
    }
    let len = a.getSize()
    let m = mean(a)
    let v = variance(a)
    var s = T.fromFloat(0.0)
    var diff: T
    for(i in 0..len) {
        diff = a[i] - m
        s = s + diff * diff * diff
    }
    let n = T.fromInt(len)

    return T.power(n * (n - T.fromFloat(1.0)) / (n - T.fromFloat(2.0)), T.fromFloat(0.5)) *
           (T.fromFloat(1.0) / n * s / T.power(v, T.fromFloat(1.5)))
}

/*
from scipy import stats
x = [0,1,2,3,4,5,6,7,8,9]
print(stats.skew(x))
print(stats.kurtosis(x))
*/
external func testSkew() {
    print("  + testSkew\n")
    var a1 = Tensor<Float64>(10, { i => Float64(i) })
    assertApproxEqual(skew(a1), 0.0, atol:1e-13)
}
