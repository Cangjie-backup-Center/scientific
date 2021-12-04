package functions
from std import math.*

/**
 * 返回数组 Arr 的 std 标准差值
 * 参数 Arr: Float16/Float32/Float64 - 传入一个数组
 * 返回值 Float16/Float32/Float64 - 返回指定数组Arr的标准差值
 */
func std(Arr: Array<Float16>): Float16 {
  let len = Arr.size()
  var avg: Float16 = 0.0
  var sum: Float16 = 0.0
  for (i in Arr) {
    avg += i
  }
  avg = avg / Float16(len)
  for (i in Arr) { 
    sum += pow(i - avg, Float16(2))
  }
  return sqrt(sum / Float16(len))
}

func std(Arr: Array<Float32>): Float32 {
  let len = Arr.size()
  var avg: Float32 = 0.0
  var sum: Float32 = 0.0
  for (i in Arr) {
    avg += i
  }
  avg = avg / Float32(len)
  for (i in Arr) { 
    sum += pow(i - avg, Float32(2))
  }
  return sqrt(sum / Float32(len))
}

func std(Arr: Array<Float64>): Float64 {
  let len = Arr.size()
  var avg: Float64 = 0.0
  var sum: Float64 = 0.0
  for (i in Arr) {
    avg += i
  }
  avg = avg / Float64(len)
  for (i in Arr) { 
    sum += pow(i - avg, Float64(2))
  }
  return sqrt(sum / Float64(len))
}


/**
 * std 标准差 接口测试案例
 * 参数 Arr_X: Float32 - 传入一个数组
 * 返回值 ans_X: Float32 - 返回指定数组Arr_X的标准差
 */
func testStd() {
  let Arr_1 = Array<Float32>(10, { i => Float32(i) })
  let ans_1 = std(Arr_1)
  print("The std of Arr is ${ans_1} (expected 2.872281)\n")

  let Arr_2 = Array<Float64>(1000, { i => Float64(i) })
  let ans_2 = std(Arr_2)
  print("The std of Arr is ${ans_2} (expected 288.674990)\n")

  let Arr_3 = Array<Float64>(100000, { i => Float64(i) })
  let ans_3 = std(Arr_3)
  print("The std of Arr is ${ans_3} (expected 28867.513458)\n")
}