from stdx import math.*

/**
* 返回数组 Arr 的 Percentile 百分位数
* 参数 Arr: Float16/Float32/Float64 - 传入一个数组
* 	   Percent: Float32 -传入指定百分位 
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
*Percentile 百分位数 接口测试案例
* 参数 Arr: Float16/Float32/Float64 - 传入一个数组
*	   Percent: Float32 -传入指定百分位
*返回值 Float32 - 返回指定数组Arr的中位数
*/
func main() {
  var Arr = Array<Float32>(5, { i => Float32(i) })
  Arr[0] = 5.0
  Arr[1] = -2.0
  Arr[2] = 3.0
  Arr[3] = 4.0
  Arr[4] = -10.0
  let p: Float32 = 39.0
  let ans = Percentile(Arr, p/100.0)
  print("The number of ${p} percent of this array is ${ans}\n")
}