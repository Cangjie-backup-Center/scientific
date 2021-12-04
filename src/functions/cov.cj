package functions

from std import math.*

/**
 * 返回数组 Arr 的 cov 协方差值
 * 参数
 *   A: Float16/Float32/Float64 - 传入一个数组
 *   B: Float16/Float32/Float64 - 传入一个数组
 * 返回值 Float16/Float32/Float64 - 返回指定数组A,B的协方差值
 */
func cov(A: Array<Float16>, B: Array<Float16>): Float16 {
  let len = A.size()
  var EA : Float16 = 0.0
  var EB : Float16 = 0.0
  var EAB : Float16 = 0.0
  for (i in 0..(len)) {
    EA += A[i]
    EB += B[i]
    EAB += A[i] * B[i]
  }
  EA = EA / Float16(len)
  EB = EB / Float16(len)
  EAB = EAB / Float16(len)
  return EAB - EA * EB
}

func cov(A: Array<Float32>, B: Array<Float32>): Float32 {
  let len = A.size()
  var EA : Float32 = 0.0
  var EB : Float32 = 0.0
  var EAB : Float32 = 0.0
  for (i in 0..(len)) {
    EA += A[i]
    EB += B[i]
    EAB += A[i] * B[i]
  }
  EA = EA / Float32(len)
  EB = EB / Float32(len)
  EAB = EAB / Float32(len)
  return EAB - EA * EB
}

func cov(A: Array<Float64>, B: Array<Float64>): Float64 {
  let len = A.size()
  var EA : Float64 = 0.0
  var EB : Float64 = 0.0
  var EAB : Float64 = 0.0
  for (i in 0..(len)) {
    EA += A[i]
    EB += B[i]
    EAB += A[i] * B[i]
  }
  EA = EA / Float64(len)
  EB = EB / Float64(len)
  EAB = EAB / Float64(len)
  return EAB - EA * EB
}

/**
 * cov 协方差值 接口测试案例
 * 返回数组 A_X,B_X 的 cov 协方差值
 * 参数
 *   A_X: Float32 - 传入一个数组
 *   B_X: Float32 - 传入一个数组
 * 返回值 Float32 - 返回指定数组A_X,B_X的协方差值
 */
func testCov() {
  let A_1 = Array<Float32>(10, { i => Float32(i) })
  let B_1 = Array<Float32>(10, { i => Float32(i+2) })
  let ans_1 = cov(A_1, B_1)
  print("The cov of A_1,B_1 is ${ans_1} (expected 8.25)\n")

  let A_2 = Array<Float64>(1000, { i => Float64(i) })
  let B_2 = Array<Float64>(1000, { i => Float64(i+2) })
  let ans_2 = cov(A_2, B_2)
  print("The cov of A_2,B_2 is ${ans_2} (expected 83333.25)\n")

  let A_3 = Array<Float64>(100000, { i => Float64(i) })
  let B_3 = Array<Float64>(100000, { i => Float64(i+2) })
  let ans_3 = cov(A_3, B_3)
  print("The cov of A_3,B_3 is ${ans_3} (expected 833333333.25)\n")
}