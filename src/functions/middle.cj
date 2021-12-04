package functions

from std import math.*

/**
 * 返回数组 Arr 的 middle 中位数
 * 参数
 *    Arr: Float16/Float32/Float64 - 传入一个数组
 *    begin：Int64 - 区间起始下标
 *    end：Int64 - 区间结束下标
 *    n: Int64 - 数组个数
 * 返回值 Float16/Float32/Float64 - 返回指定数组Arr的中位数
 */
func middle(Arr: Array<Float32>, begin: Int64, end: Int64, n: Int64): Float32 {
  if (n == 1){
    return Arr[0]
  }
  var i: Int64 = begin
  for (j in (i+1)..(end+1)) {
    if (Arr[j] <= Arr[begin]) {
      i = i + 1
      var t = Arr[i]
      Arr[i] = Arr[j]
      Arr[j] = t
    }
  }
  var t = Arr[begin]
  Arr[begin] = Arr[i]
  Arr[i] = t
  if (i < n / 2) {
    return middle(Arr, i+1, end, n)
  }
  else if (i > n /2) {
    return middle(Arr, begin, i-1, n)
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
 * middle 中位数 接口测试案例
 * 参数  
 *   Arr_X: Float32 - 传入一个数组
 *   begin：Int64 - 区间起始下标
 *   end：Int64 - 区间结束下标
 *   n: Int64 - 数组个数
 * 返回值 ans_X: Float32 - 返回指定数组Arr的中位数
 */
func testMiddle() {
  let Arr_1 = Array<Float32>(10, { i => Float32(i) })
  let ans_1 = middle(Arr_1, 0, Arr_1.size()-1, Arr_1.size())
  print("The middle of Arr_1 is ${ans_1}\n")

  let Arr_2 = Array<Float32>(1000, { i => Float32(i) })
  let ans_2 = middle(Arr_2, 0, Arr_2.size()-1, Arr_2.size())
  print("The middle of Arr_2 is ${ans_2}\n")

  let Arr_3 = Array<Float32>(100000, { i => Float32(i) })
  let ans_3 = middle(Arr_3, 0, Arr_3.size()-1, Arr_3.size())
  print("The middle of Arr_3 is ${ans_3}\n")
}