package stats.summary

import numbers.Float
import numbers.assertApproxEqual
import linear.Tensor

external func kurtosis<T>(a: Tensor<T>): T where T <: Float<T> {
    if (!a.isVector()) {
        throw IllegalArgumentException("kurtosis: currently only support vectors.")
    }
    let len = a.getSize()
    let m = mean(a)
    let v = variance(a)

    var diff: T
    var diffsq: T
    var s = T.fromFloat(0.0)
    for (i in 0..len) {
        diff = a[i] - m
        diffsq = diff * diff
        s = s + diffsq * diffsq
    }

    return (s / T.fromInt(len)) / (v * v) - T.fromFloat(3.0)
}

// python的pandas库和stats库计算偏度与峰度的公式不同，pandas使用的样本无偏估计，
// stats库使用的样本有偏估计，我们采用的stats有偏估计
// 要修改为无偏估计的话，var()函数也需要修改。
external func testKurtosis() {
    print("  + testKurtosis\n")
    var a1 = Tensor<Float64>(10, { i => Float64(i) })
    assertApproxEqual(kurtosis(a1), -1.2242424242424244, atol:1e-13)
}
