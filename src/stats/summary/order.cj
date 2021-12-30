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
