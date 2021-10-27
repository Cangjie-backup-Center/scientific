from stdx import math.*

/**
* 返回数组 Arr 的 middle 中位数
* 参数 Arr: Float16/Float32/Float64 - 传入一个数组
* 	   beg：Int64 - 区间起始下标
*      end：Int64 - 区间结束下标
*      n: Int64 - 数组个数
* 返回值 Float16/Float32/Float64 - 返回指定数组Arr的中位数
*/
func middle(Arr: Array<Float32>, beg: Int64, end: Int64, n: Int64): Float32 {
	if (n == 1){
			return Arr[0]
	}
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
	if (i < n / 2) {
		return middle(Arr, i+1, end, n)
	}
	else if (i > n /2) {
		return middle(Arr, beg, i-1, n)
	}
	else {
		if (n % 2 > 0) {
				return Arr[i]
		}
		else {
			var m: Float32 = Arr[0]
			for (j in 1..i) {
				if (Arr[j] > m) {
				  m = Arr[j]
				}
			}
			return (Arr[i] + m) / Float32(2)
		}
	}
}


/**
*middle 中位数 接口测试案例
*参数 Arr: Float32 - 传入一个数组
* 	   beg：Int64 - 区间起始下标
*      end：Int64 - 区间结束下标
*      n: Int64 - 数组个数
*返回值 ans: Float32 - 返回指定数组Arr的中位数
*/
func main() {
  let Arr = Array<Float32>(5, { i => Float32(i) })
  let ans = middle(Arr, 0, Arr.size()-1, Arr.size())
  print("The middle of Arr is ${ans}\n")
}