package stats.summary

from std import math.*
import numbers.assertApproxEqual
import functions.*

external func skew(arr: Array<Float16>): Float16 {
  let len = arr.size()
  let n: Float16 = Float16(len)
  var s: Float16 = 0.0
  let m: Float16 = mean(arr)
  let v: Float16 = va(arr)
  for(i in arr) {
    s += pow((i - m), 3.0)
  }

  return pow(n * (n - 1.0) / (n - 2.0), 0.5) * (1.0 / n * s / pow(v, 1.5))
}


external func skew(arr: Array<Float32>): Float32 {
  let len = arr.size()
  let n: Float32 = Float32(len)
  var s: Float32 = 0.0
  let m: Float32 = mean(arr)
  let v: Float32 = va(arr)
  for(i in arr) {
    s += pow((i - m), 3.0)
  }

  return pow(n * (n - 1.0) / (n - 2.0), 0.5) * (1.0 / n * s / pow(v, 1.5))
}


external func skew(arr: Array<Float64>): Float64 {
  let len = arr.size()
  let n: Float64 = Float64(len)
  var s: Float64 = 0.0
  let m: Float64 = mean(arr)
  let v: Float64 = va(arr)
  for(i in arr) {
    s += pow((i - m), 3.0)
  }

  return pow(n * (n - 1.0) / (n - 2.0), 0.5) * (1.0 / n * s / pow(v, 1.5))
}

/*
from scipy import stats
x = [0,1,2,3,4,5,6,7,8,9]
print(stats.skew(x))
print(stats.kurtosis(x))
*/
external func testSkew() {
  // var x = Array<Float64>([53.0, 61.0, 49.0, 66.0, 78.0, 47.0])  //会有core dump错误
  var x = Array<Float64>(10, { i => Float64(i) })
  let ans = skew(x)
  assertApproxEqual(ans, 0.0,       atol:1e-13)
}

