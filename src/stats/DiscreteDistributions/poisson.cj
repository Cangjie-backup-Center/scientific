package stats.DiscreteDistributions

import stats.ContinuousDistributions.uniformSample
import stats.Utils.*
from math import math.*

/*
 * Probability density function for poisson distribution
 */
func poissonPDF(lambda: Float64, x: Int64): Float64 {
  return pow(lambda, Float64(x)) * exp(-lambda) / Float64(fac(x))
}

/*
 * Cumulative density function for poisson distribution
 */
func poissonCDF(lambda: Float64, x: Int64) : Float64{

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += poissonPDF(lambda, i)
  }
  return ans
}


/*
 * Sampling from the poisson distribution
 */
external func poissonSampleUInt64(k: Float64): Int64{

  var a: Float64 = exp(-k)
  var b: Float64 = 1.0
  var u: Float64 = 0.0
  var x: Int64 = 0
  var i: Int64 = 0

  do {
    u = uniformSample() //u为0-1之间的随机数
    b *= u
    i++
  } while (b >= a)

  x = i - 1
  return x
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
//       let ans = poissonSampleUInt64(12.0)
//       print("${ans},")
//     }
    
// }
