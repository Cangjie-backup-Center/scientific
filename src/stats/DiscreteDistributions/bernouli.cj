package stats.DiscreteDistributions

import stats.ContinuousDistributions.uniformSample
import Utils.*

/*
 * Probability density function for bernouli distribution
 */
func bernouliPDF(n: Int64, k: Int64, p: Float64): Float64 {
  if (n >= 0) {
    return Float64(C(n, k)) * pow(p, Float64(k)) * pow(1.0 - p, Float64(n - k))
  } else {
    return 0.0; //输入的n不在有效范围内
  }
}

/*
 * Cumulative density function for bernouli distribution
 */
func bernouliCDF(x: Int64, n: Int64, p: Float64): Float64{

  if (x <= 0) {
    return 0.0
  }
  if (x >= n) {
    return 1.0
  }

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += bernouliPDF(n, i, p)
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