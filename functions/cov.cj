from stdx import math.*

/**
* 返回数组 Arr 的 cov 协方差值
* 参数 Arr: Float16/Float32/Float64 - 传入一个数组
* 返回值 Float16/Float32/Float64 - 返回指定数组Arr的协方差值
*/
func cov(A: Array<Float16>, B: Array<Float16>): Float16 {
  let len = A.size()
  var EA : Float32 = 0.0
  var EB : Float32 = 0.0
  var EAB : Float32 = 0.0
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
  var EA : Float32 = 0.0
  var EB : Float32 = 0.0
  var EAB : Float32 = 0.0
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
* 返回数组 Arr 的 cov 协方差值
* 参数 Arr: Float32 - 传入一个数组
* 返回值 Float32 - 返回指定数组Arr的协方差值
*/
func main() {
  let A = Array<Float32>(10, { i => Float32(i) })
  let B = Array<Float32>(10, { i => Float32(i+2) })
  let ans = cov(A, B)
  print("The cov of A,B is ${ans}\n")
}