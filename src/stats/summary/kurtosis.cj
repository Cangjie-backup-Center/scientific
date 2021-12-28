package stats.summary

from std import math.*
import numbers.assertApproxEqual
import functions.*

external func kurtosis(arr: Array<Float64>): Float64 {
  let len = arr.size()
  let n: Float64 = Float64(len)
  var s: Float64 = 0.0
  let m: Float64 = mean(arr)
  let v: Float64 = va(arr)

  print("${v}\n")
  print("${m}\n")
  print("${n}\n")
  for(i in arr) {
    s += pow((i - m), 4.0)
  }
  print("${s}\n")
  return (s / n) / (pow(v, 2.0)) - 3.0
}

//python的pandas库和stats库计算偏度与峰度的公式不同，pandas使用的样本无偏估计，stats库使用的样本有偏估计，我们采用的stats有偏估计
//要修改为无偏估计的话，var()函数也需要修改
external func testKurtosis() {
  var x = Array<Float64>(10, { i => Float64(i) })
  let ans = kurtosis(x)
  assertApproxEqual(ans, -1.2242424242424244,       atol:1e-13)
}

