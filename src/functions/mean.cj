package functions

from std import math.*

import numbers.Float
import numbers.assertApproxEqual

/**
 * 返回数组 a 的 mean 平均值
 * 参数 a: Float16/Float32/Float64 - 传入一个数组
 * 返回值 Float16/Float32/Float64 - 返回指定数组a的平均值
 */
external func mean<T>(a: Array<T>): T where T <: Float<T> {
  let len = a.size()
  var sum = T.fromFloat(0.0)
  for (i in a) {
    sum = sum + i
  }
  return sum / T.fromInt(len)
}

external func testMean() {
  let a1 = Array<Float16>(10, { i => Float16(i) })
  assertApproxEqual(mean(a1), Float16(4.5))

  let a2 = Array<Float32>(1000, { i => Float32(i) })
  assertApproxEqual(mean(a2), Float32(499.5))

  let a3 = Array<Float64>(100000, { i => Float64(i) })
  assertApproxEqual(mean(a3), Float64(49999.5))
}
