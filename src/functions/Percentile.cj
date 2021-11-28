package functions
from math import math.*

/**
* 返回数组 Arr 的 Percentile 百分位数
* 参数 	
*		  Arr: Float16/Float32/Float64 - 传入一个数组
* 	  Percent: Float32 -传入指定百分位 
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
* 参数
*			Arr_X: Float16/Float32/Float64 - 传入一个数组
*			Percent_X: Float32 -传入指定百分位
*返回值 Float32 - 返回指定数组Arr_X的百分位数
*/
func main() {
  var Arr_1 = Array<Float32>(5, { i => Float32(i) })
  Arr_1[0] = 5.0
  Arr_1[1] = -2.0
  Arr_1[2] = 3.0
  Arr_1[3] = 4.0
  Arr_1[4] = -10.0
  let Percent_1: Float32 = 39.0
  let ans_1 = Percentile(Arr_1, Percent_1/100.0)
  print("The number of ${Percent_1} percent of this array is ${ans_1}\n")

	var Arr_2 = Array<Float32>(10, { i => Float32(i) })
  Arr_2[0] = 10.1
  Arr_2[1] = 79.2
  Arr_2[2] = 48.8
  Arr_2[3] = -20.9
  Arr_2[4] = -88.4
	Arr_2[5] = -32.7
	Arr_2[6] = -8.5
	Arr_2[7] = -1.4
	Arr_2[8] = 34.2
	Arr_2[9] = 31.1
  let Percent_2: Float32 = 50.0
  let ans_2 = Percentile(Arr_2, Percent_2/100.0)
  print("The number of ${Percent_2} percent of this array is ${ans_2}\n")

	var Arr_3 = Array<Float32>(15, { i => Float32(i) })
  Arr_3[0] = 2.9
  Arr_3[1] = 0.1
  Arr_3[2] = -0.1
  Arr_3[3] = -0.2
  Arr_3[4] = 0.3
	Arr_3[5] = 22.1
  Arr_3[6] = -0.5
  Arr_3[7] = 3.2
  Arr_3[8] = 3.1
  Arr_3[9] = 62.3
	Arr_3[10] = -12.8
  Arr_3[11] = -7.7
  Arr_3[12] = 7.7
  Arr_3[13] = 77.7
  Arr_3[14] = -77.7
  let Percent_3: Float32 = 70.0
  let ans_3 = Percentile(Arr_3, Percent_3/100.0)
  print("The number of ${Percent_3} percent of this array is ${ans_3}\n")
}