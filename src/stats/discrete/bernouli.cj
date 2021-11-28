package stats.discrete

import stats.continuous.uniformSample
import stats.utils.*

/*
 * Probability density function for bernouli distribution
 */
func bernouliPDF(k: Int64, n: Int64, p: Float64): Float64 {
  if (k >= 0 && n >= k) {
    return Float64(C(n, k)) * pow(p, Float64(k)) * pow(1.0 - p, Float64(n - k))
  } else {
    return 0.0; //输入的n不在有效范围内
  }
}

/*
 * Cumulative density function for bernouli distribution
 */
func bernouliCDF(x: Int64, n: Int64, p: Float64): Float64{

  if (x < 0) {
    return 0.0
  }
  if (x > n) {
    return 1.0
  }

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += bernouliPDF(i, n, p)
  }
  return ans
}

//伯努利分布取样n个
external func bernouliSample(p: Float64, n: Int64) {
  var ans = 0
  for (i in 0..n) {
    let u:Float64 = uniformSample()
    if (u < p) {
      ans++
    }
  }
  return ans
}

//取样
external func bernouliSample(p: Float64) {
  return bernouliSample(p, 1)
}


// func main() {
//     var seed: UInt32 = 1
//     Random.mt19937_seed(seed)

//     /* Test for generate 10 random uint32 */
//     // for (x in 0..10) {
//     //   let ans = Random.mt19937_next32()
//     // }

//     // for (i in 0..100) {
//     //   let ans = Random.uniform()
//     //   print("${ans}\n")
//     // }
//     for (i in 0..10000) {
//       let ans = bernouliSample(0.2, 100)
//       print("${ans},")
//     }
    
// }


external func testBernouli() {

  // //伯努利分布的密度函数测试
  // print("bernouliPDF(10, 1, 0.2) = ${bernouliPDF(10, 1, 0.2)}\n")
  // print("bernouliPDF(10, 2, 0.2) = ${bernouliPDF(10, 2, 0.2)}\n")
  // print("bernouliPDF(10, 3, 0.2) = ${bernouliPDF(10, 3, 0.2)}\n")
  // print("bernouliPDF(10, 4, 0.2) = ${bernouliPDF(10, 4, 0.2)}\n")
  // print("bernouliPDF(10, 5, 0.2) = ${bernouliPDF(10, 5, 0.2)}\n")

  //伯努利分布的累积密度函数测试
  print("bernouliCDF test:\n")
  print("binom(1, 10, 0.2) cdf in python: 0.3758096384,       in cangjie: ${bernouliCDF(1, 10, 0.2)}\n")
  print("binom(2, 10, 0.2) cdf in python: 0.6777995264000001, in cangjie: ${bernouliCDF(2, 10, 0.2)}\n")
  print("binom(3, 10, 0.2) cdf in python: 0.8791261184000001, in cangjie: ${bernouliCDF(3, 10, 0.2)}\n")
  print("binom(4, 10, 0.2) cdf in python: 0.9672065024000001, in cangjie: ${bernouliCDF(4, 10, 0.2)}\n")
  print("binom(5, 10, 0.2) cdf in python: 0.9936306176,       in cangjie: ${bernouliCDF(5, 10, 0.2)}\n")

  //伯努利分布取样测试
  print("bernouli sample test:\n")
  for(i in 0..10) {
    print("Bernouli distribution sample: bernouliSample(0.2, 10) = ${bernouliSample(0.2, 10)}\n")
  }

}