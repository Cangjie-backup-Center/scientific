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

external func testMean(): Unit {
  let a1 = Tensor<Float32>(10, { i => Float32(i) })
  assertApproxEqual(mean(a1), Float32(4.5))

  let a2 = Tensor<Float32>(1000, { i => Float32(i) })
  assertApproxEqual(mean(a2), Float32(499.5))

  let a3 = Tensor<Float64>(100000, { i => Float64(i) })
  assertApproxEqual(mean(a3), Float64(49999.5))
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

external func testVariance() {
    let a1 = Tensor<Float32>(10, { i => Float32(i) })
    assertApproxEqual(variance(a1), Float32(8.25))

    let a2 = Tensor<Float64>(1000, { i => Float64(i) })
    print("${variance(a2)}")
    assertApproxEqual(variance(a2), Float64(83333.25), atol:1e-2)

    let a3 = Tensor<Float64>(100000, { i => Float64(i) })
    print("${variance(a3)}")
    assertApproxEqual(variance(a3), Float64(833333333.25), atol:1e-2)
}
