package functions
from std import math.*

/**
 * 返回数组 Arr 的 mean 平均值
 * 参数 Arr: Float16/Float32/Float64 - 传入一个数组
 * 返回值 Float16/Float32/Float64 - 返回指定数组Arr的平均值
 */
func mean(Arr: Array<Float16>): Float16 {
  let len = Arr.size()
  var sum: Float16 = 0.0
  for (i in Arr) {
    sum += Float16(i)
  }
  return sum / Float16(len)
}

func mean(Arr: Array<Float32>): Float32 {
  let len = Arr.size()
  var sum: Float32 = 0.0
  for (i in Arr) {
    sum += Float32(i)
  }
  return sum / Float32(len)
}

func mean(Arr: Array<Float64>): Float64 {
  let len = Arr.size()
  var sum: Float64 = 0.0
  for (i in Arr) {
    sum += Float64(i)
  }
  return sum / Float64(len)
}


/**
 * mean 平均值 接口测试案例
 * 参数 Arr_X: Float32 - 传入一个数组
 * 返回值 ans_X: Float32 - 返回指定数组Arr_X的平均值
 */
func testMean() {
  let Arr_1 = Array<Float32>(10, { i => Float32(i) })
  let ans_1 = mean(Arr_1)
  print("The mean of Arr is ${ans_1} (expected 4.5)\n")

  let Arr_2 = Array<Float32>(1000, { i => Float32(i) })
  let ans_2 = mean(Arr_2)
  print("The mean of Arr is ${ans_2} (expected 499.5)\n")

  let Arr_3 = Array<Float64>(100000, { i => Float64(i) })
  let ans_3 = mean(Arr_3)
  print("The mean of Arr_3 is ${ans_3} (expected 49999.5)\n")
}