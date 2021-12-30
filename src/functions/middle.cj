package functions
from std import math.*
from std import util.*

foreign func malloc(size: UIntNative) : CPointer<Unit>
foreign func free(p: CPointer<Unit>) : Unit

/**
 * 返回数组 Arr 的 middle 中位数
 * 参数
 *    Arr: Float32 - 传入一个数组
 *    begin：Int64 - 区间起始下标
 *    end：Int64 - 区间结束下标
 *    n: Int64 - 数组个数
 * 返回值 Float32 - 返回指定数组Arr的中位数
 */
func swap_M(arr: CPointer<Float32>, i: Int64, j: Int64): Unit {
  let tmp= unsafe { (arr + i).read() }
  unsafe { (arr + i).write(unsafe { (arr + j).read() } ) }
  unsafe { (arr + j).write(tmp) }
}

func insertionSort_M(arr: CPointer<Float32>, begin: Int64, end: Int64): Unit {
  if (begin >= end) {
    return
  }
  for (i in (begin + 1)..(end + 1)) {
    var j = i
    while (j > begin) {
      let num_x = unsafe { (arr + j).read() }
      let num_y = unsafe { (arr + j - 1).read() }
      if (num_x < num_y) {
        swap_M(arr, j , j-1)
      } else {
        break
      }
      j--
    }
  }
}

func partition_M(arr: CPointer<Float32>, begin: Int64, end: Int64, pivot: Float32): CPointer<Int64> {
  var L = begin - 1
  var R = end + 1
  var cur = begin
  while (cur != R) {
    let b = unsafe{ (arr + cur).read() }
    if (b > pivot){
      R--
      swap_M(arr, cur, R)
    } else if (b < pivot) {
      L++
      swap_M(arr, cur, L)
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

func getMedian_M(arr: CPointer<Float32>, begin: Int64, end: Int64): Float32 {
  insertionSort_M(arr, begin, end);
  let sum = end + begin
  let mid = (sum / 2) + (sum % 2)
  let b = unsafe { (arr + mid).read() }
  return b
}

func medianOfMedians_M(arr: CPointer<Float32>, begin: Int64, end: Int64): Float32{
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
    let M = getMedian_M(arr, beginI, min(endI, end))
    unsafe { (medians + i).write(M) }
  }
  var ans = BFPRT_M(medians, 0, medians_length - 1, medians_length / 2)
  unsafe{ free(p) }
  return ans
}

func BFPRT_M(arr: CPointer<Float32>, begin: Int64, end: Int64, i: Int64): Float32 {
  if (begin == end) {
    let b = unsafe { (arr + begin).read() }
    return b
  }
  let pivot = medianOfMedians_M(arr, begin, end)
  let pivotRange = partition_M(arr, begin, end, pivot)
  let l = unsafe { pivotRange.read()}
  let r = unsafe { (pivotRange + 1).read() }
  if (i >= l && i <= r) {
    let b = unsafe { (arr + i).read() }
    return b
  } else if (i < l) {
    return BFPRT_M(arr, begin, l-1, i);
  } else {
    return BFPRT_M(arr, r+1, end, i);
  }
} 

func middle(arr: CPointer<Float32>, begin: Int64, end: Int64): Float32 {
  let num = end - begin + 1
  if (num % 2 == 1){
    return BFPRT_M(arr, begin, end, (begin + end) / 2)
  } else {
    let i = (begin + end) / 2
    let j = (begin + end + 1) / 2
    return (BFPRT_M(arr, begin, end, i) + BFPRT_M(arr, begin, end, j)) / Float32(2)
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
external func testMiddle() {
  let Arr_1_size: Int64 = 100
  var p = unsafe { malloc(UIntNative(Arr_1_size * 4)) }
  var Arr_1 = unsafe { CPointer<Float32>(p) }
  for (i in 0..Arr_1_size ) {
    unsafe { (Arr_1 + i).write(Float32(i)) }
  }
  let ans_1 = middle(Arr_1, 0, Arr_1_size - 1)
  print("The middle of Arr_1 is ${ans_1}\n")

  let Arr_2_size: Int64 = 10000
  p = unsafe { malloc(UIntNative(Arr_2_size * 4)) }
  var Arr_2 = unsafe { CPointer<Float32>(p) }
  for (i in 0..Arr_2_size ) {
    unsafe { (Arr_2 + i).write(Float32(i)) }
  }
  let ans_2 = middle(Arr_2, 0, Arr_2_size - 1)
  print("The middle of Arr_2 is ${ans_2}\n")

  let Arr_3_size: Int64 = 1000000
  p = unsafe { malloc(UIntNative(Arr_3_size * 4)) }
  var Arr_3 = unsafe { CPointer<Float32>(p) }
  for (i in 0..Arr_3_size ) {
    unsafe { (Arr_3 + i).write(Float32(i)) }
  }
  let ans_3 = middle(Arr_3, 0, Arr_3_size - 1)
  print("The middle of Arr_3 is ${ans_3}\n")
}