package stats.summary

import numbers.Float
import numbers.assertApproxEqual
import linear.Tensor

external func mean<T>(a: Tensor<T>): T where T <: Float<T> {
    if (!a.isVector()) {
        throw IllegalArgumentException("mean: currently only support vectors.")
    }

    let len = a.getSize()
    var sum = T.fromFloat(0.0)
    for (i in 0..len) {
        sum = sum + a[i]
    }
    return sum / T.fromInt(len)
}

external func variance<T>(a: Tensor<T>): T where T <: Float<T> {
    if (!a.isVector()) {
        throw IllegalArgumentException("variance: currently only support vectors.")
    }

    let len = a.getSize()
    var avg = mean(a)
    var sum = T.fromFloat(0.0)
    for (i in 0..len) {
        var diff = a[i] - avg
        sum = sum + diff * diff
    }
    return sum / T.fromInt(len)
}

external func covariance<T>(a: Tensor<T>, b: Tensor<T>): T where T <: Float<T> {
    if (!(a.isVector() && b.isVector() && a.getSize() == b.getSize())) {
        throw IllegalArgumentException("covariance: input must be vectors of same size.")
    }

    let len = a.getSize()
    var sa = T.fromFloat(0.0)
    var sb = T.fromFloat(0.0)
    var sab = T.fromFloat(0.0)
    for (i in 0..len) {
        sa = sa + a[i]
        sb = sb + b[i]
        sab = sab + a[i] * b[i]
    }

    var n = T.fromInt(len)
    return sab / n - (sa / n) * (sb / n)
}

external func std<T>(a: Tensor<T>): T where T <: Float<T> {
    return T.sqrt(variance(a))
}

external func testMean(): Unit {
    print("    - testMean\n")
  let a1 = Tensor<Float32>(10, { i => Float32(i) })
  assertApproxEqual(mean(a1), Float32(4.5))

  let a2 = Tensor<Float32>(1000, { i => Float32(i) })
  assertApproxEqual(mean(a2), Float32(499.5))

  let a3 = Tensor<Float64>(100000, { i => Float64(i) })
  assertApproxEqual(mean(a3), Float64(49999.5))
}

external func testVariance() {
    print("    - testVariance\n")
    let a1 = Tensor<Float32>(10, { i => Float32(i) })
    assertApproxEqual(variance(a1), Float32(8.25))

    let a2 = Tensor<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(variance(a2), Float64(83333.25), atol:1e-2)

    let a3 = Tensor<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(variance(a3), Float64(833333333.25), atol:1e-2)
}

external func testCovariance() {
    print("    - testCovariance\n")
    let a1 = Tensor<Float32>(10, { i => Float32(i) })
    let b1 = Tensor<Float32>(10, { i => Float32(i+2) })
    assertApproxEqual(covariance(a1, b1), Float32(8.25))

    let a2 = Tensor<Float64>(1000, { i => Float64(i) })
    let b2 = Tensor<Float64>(1000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a2, b2), Float64(83333.25), atol:1e-2)

    let a3 = Tensor<Float64>(100000, { i => Float64(i) })
    let b3 = Tensor<Float64>(100000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a3, b3), Float64(833333333.25), atol:1e-2)
}

external func testStd() {
    print("    - testStd\n")
    let a1 = Tensor<Float32>(10, { i => Float32(i) })
    assertApproxEqual(std(a1), Float32(2.872281), atol:Float32(1e-5))

    let a2 = Tensor<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(std(a2), Float64(288.674990), atol:1e-6)

    let a3 = Tensor<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(std(a3), Float64(28867.513458), atol:1e-6)
}

external func testSummaryBasic() {
    print("  + testSummaryBasic\n")
    testMean()
    testVariance()
    testCovariance()
    testStd()
}
