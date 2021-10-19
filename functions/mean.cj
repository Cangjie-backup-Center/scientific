from stdx import math.*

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
*mean 平均值 接口测试案例
*参数 Arr: Float32 - 传入一个数组
*返回值 ans: Float32 - 返回指定数组Arr的平均值
*/
func main() {
  let Arr = Array<Float32>(10, { i => Float32(i) })
  let ans = mean(Arr)
  print("The mean of Arr is ${ans}\n")
}