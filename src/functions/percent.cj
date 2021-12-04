package functions
from std import math.*

/**
 * 返回数组 Arr 的 Percentile 百分位数
 * 参数
 *   Arr: Float16/Float32/Float64 - 传入一个数组
 *   Percent: Float32 -传入指定百分位 
 * 返回值 Float16/Float32/Float64 - 返回指定数组Arr的指定百分位数
 */
func Percentile(Arr: Array<Float32>, Percent: Float32): Float32 {
  let n: Int64 = Arr.size()
  var id: Int64 = 1
  for (i in 1..n+1) {
    if (abs(Float32(i) / Float32(n) - Percent) < abs(Float32(id) / Float32(n) - Percent)) {
      id = i
    }
  }
  return search(Arr, 0, n - 1, id -1)
}

func search(Arr: Array<Float32>, beg: Int64, end: Int64, id: Int64): Float32 {
  var i: Int64 = beg
  for (j in (i+1)..(end+1)) {
    if (Arr[j] <= Arr[beg]) {
      i = i + 1
      var t: Float32 = Arr[i]
      Arr[i] = Arr[j]
      Arr[j] = t
    }
  }
  var t: Float32 = Arr[beg]
  Arr[beg] = Arr[i]
  Arr[i] = t
  if (i < id) {
    return search(Arr, i+1, end, id)
  }
  else if (i > id) {
    return search(Arr, beg, i-1, id)
  }
  else {
    return Arr[i]
  }
}

/**
 * Percentile 百分位数 接口测试案例
 * 参数
 *   Arr_X: Float16/Float32/Float64 - 传入一个数组
 *   Percent_X: Float32 -传入指定百分位
 *返回值 Float32 - 返回指定数组Arr_X的百分位数
 */
func testPercent() {
  var Arr_1 = Array<Float32>([5.0, -2.0, 3.0, 4.0, -10.0])
  let Percent_1 = 39
  let ans_1 = Percentile(Arr_1, Float32(Percent_1)/100.0)
  print("The number of ${Percent_1} percent of this array is ${ans_1}\n")

  var Arr_2 = Array<Float32>([10.1, 79.2, 48.8, -20.9, -88.4, -32.7, -8.5, -1.4, 34.2, 31.1])
  let Percent_2 = 50
  let ans_2 = Percentile(Arr_2, Float32(Percent_2)/100.0)
  print("The number of ${Percent_2} percent of this array is ${ans_2}\n")

  var Arr_3 = Array<Float32>([2.9, 0.1, -0.1, -0.2, 0.3, 22.1, -0.5, 3.2,
                              3.1, 62.3, -12.8, -7.7, 7.7, 77.7, -77.7])
  let Percent_3 = 70
  let ans_3 = Percentile(Arr_3, Float32(Percent_3)/100.0)
  print("The number of ${Percent_3} percent of this array is ${ans_3}\n")
}