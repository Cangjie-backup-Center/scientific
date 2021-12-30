package functions
from std import math.*

import numbers.Float
import utils.assertApproxEqual

/**
 * 返回数组 Arr 的 var 方差值
 * 参数 Arr: Float16/Float32/Float64 - 传入一个数组
 * 返回值 Float16/Float32/Float64 - 返回指定数组Arr的方差值
 */
external func Var<T>(Arr: Array<T>): T where T <: Float<T> {
  let temp_len = Arr.size()
  let len = T.fromInt(temp_len)
  var avg = T.fromFloat(0.0)
  var sum = T.fromFloat(0.0)
  for (i in Arr) {
    avg = avg + i
  }
  avg = avg / len
  for (i in Arr) { 
    sum = sum + ((i - avg) * (i - avg))
  }
  return sum / len
 
}

/**
 * var 方差值 接口测试案例
 * 参数 Arr_X: Float32 - 传入一个数组
 * 返回值 ans_X: Float32 - 返回指定数组Arr_X的方差
 */
external func testVar() {
  let Arr_1 = Array<Float16>(10, { i => Float16(i) })
  let ans_1 = Var(Arr_1)
  print("The var of Arr_1 is ${ans_1} (expected 8.25)\n")

  let Arr_2 = Array<Float32>(1000, { i => Float32(i) })
  let ans_2 = Var(Arr_2)
  print("The var of Arr_2 is ${ans_2} (expected 833333.25)\n")

  let Arr_3 = Array<Float64>(100000, { i => Float64(i) })
  let ans_3 = Var(Arr_3)
  print("The var of Arr_3 is ${ans_3} (expected 833333333.25)\n")
}