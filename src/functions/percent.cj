package functions
from std import math.*
from std import util.*

// foreign func malloc(size: UIntNative) : CPointer<Unit>
// foreign func free(p: CPointer<Unit>) : Unit

/**
 * 返回数组 Arr 的 Percentile 百分位数
 * 参数
 *   Arr: Float32- 传入一个数组
 *   Percent: Float32 -传入指定百分位 
 * 返回值 Float32 - 返回指定数组Arr的指定百分位数
 */
func Percentile(Arr: Array<Float32>, Percent: Float32): Float32 {
  let n: Int64 = Arr.size()
  var id: Int64 = 1
  for (i in 1..n+1) {
    if (abs(Float32(i) / Float32(n) - Percent) < abs(Float32(id) / Float32(n) - Percent)) {
      id = i
    }
  }
  var p = unsafe { malloc(UIntNative(n * 4)) }
  var arr = unsafe { CPointer<Float32>(p) }
  for (i in 0..n) {
    unsafe{ (arr + i).write(Arr[i]) }
  }
  var ans = BFPRT(arr, 0, n, id - 1)
  unsafe{ free(p) }
  return ans
}

func swap(arr: CPointer<Float32>, i: Int64, j: Int64): Unit {
  let tmp= unsafe { (arr + i).read() }
  unsafe { (arr + i).write(unsafe { (arr + j).read() } ) }
  unsafe { (arr + j).write(tmp) }
}

func insertionSort(arr: CPointer<Float32>, begin: Int64, end: Int64): Unit {
  if (begin >= end) {
    return
  }
  for (i in (begin + 1)..(end + 1)) {
    var j = i
    while (j > begin) {
      let num_x = unsafe { (arr + j).read() }
      let num_y = unsafe { (arr + j - 1).read() }
      if (num_x < num_y) {
        swap(arr, j , j-1)
      } else {
        break
      }
      j--
    }
  }
}

func partition(arr: CPointer<Float32>, begin: Int64, end: Int64, pivot: Float32): CPointer<Int64> {
  var L = begin - 1
  var R = end + 1
  var cur = begin
  while (cur != R) {
    let b = unsafe{ (arr + cur).read() }
    if (b > pivot){
      R--
      swap(arr, cur, R)
    } else if (b < pivot) {
      L++
      swap(arr, cur, L)
      cur++
    } else {
      cur++
    }
  }
  var p = unsafe { malloc(UIntNative(2 * 8)) }
  var pation = unsafe { CPointer<Int64>(p) }
  unsafe{ pation.write(L + 1) }
  unsafe{ (pation + 1).write(R - 1) }
  return pation
}

func getMedian(arr: CPointer<Float32>, begin: Int64, end: Int64): Float32 {
  insertionSort(arr, begin, end);
  let sum = end + begin
  let mid = (sum / 2) + (sum % 2)
  let b = unsafe { (arr + mid).read() }
  return b
}

func medianOfMedians(arr: CPointer<Float32>, begin: Int64, end: Int64): Float32{
  let num: Int64 = end - begin + 1
  let offset: Int64
  if (num % 5 == 0) {
    offset = 0
  } else {
    offset = 1
  }
  let medians_length: Int64 = num / 5 + offset
  var p = unsafe { malloc(UIntNative(medians_length * 4)) }
  var medians = unsafe { CPointer<Float32>(p) }
  for (i in 0..medians_length) {
    let beginI = begin + i *5
    let endI = beginI + 4
    let M = getMedian(arr, beginI, min(endI, end))
    unsafe { (medians + i).write(M) }
  }
  var ans = BFPRT(medians, 0, medians_length - 1, medians_length / 2)
  unsafe{ free(p) }
  return ans
}

func BFPRT(arr: CPointer<Float32>, begin: Int64, end: Int64, i: Int64): Float32 {
  if (begin == end) {
    let b = unsafe { (arr + begin).read() }
    return b
  }
  let pivot = medianOfMedians(arr, begin, end)
  let pivotRange = partition(arr, begin, end, pivot)
  let l = unsafe { pivotRange.read()}
  let r = unsafe { (pivotRange + 1).read() }
  if (i >= l && i <= r) {
    let b = unsafe { (arr + i).read() }
    return b
  } else if (i < l) {
    return BFPRT(arr, begin, l-1, i);
  } else {
    return BFPRT(arr, r+1, end, i);
  }
} 




/**
 * Percentile 百分位数 接口测试案例
 * 参数
 *   Arr_X: Float32 - 传入一个数组
 *   Percent_X: Float32 -传入指定百分位
 * 返回值 Float32 - 返回指定数组Arr_X的百分位数
 */
external func testPercent() {
  var Arr_1 = Array<Float32>([5.0, -2.0, 3.0, 4.0, -10.0])
  let Percent_1 = 39
  let ans_1 = Percentile(Arr_1, Float32(Percent_1) / 100.0)
  print("The number of ${Percent_1} percent of this array is ${ans_1}\n")

  var Arr_2 = Array<Float32>([10.1, 79.2, 48.8, -20.9, -88.4, -32.7, -8.5, -1.4, 34.2, 31.1])
  let Percent_2 = 50
  let ans_2 = Percentile(Arr_2, Float32(Percent_2) / 100.0)
  print("The number of ${Percent_2} percent of this array is ${ans_2}\n")

  var Arr_3 = Array<Float32>([2.9, 0.1, -0.1, -0.2, 0.3, 22.1, -0.5, 3.2,
                              3.1, 62.3, -12.8, -7.7, 7.7, 77.7, -77.7])
  let Percent_3 = 70
  let ans_3 = Percentile(Arr_3, Float32(Percent_3) / 100.0)
  print("The number of ${Percent_3} percent of this array is ${ans_3}\n")
}