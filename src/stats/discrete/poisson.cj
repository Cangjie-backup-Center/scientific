package stats.discrete

import stats.continuous.uniformSample
import numbers.assertApproxEqual
import stats.utils.*
from std import math.*

/*
 * Probability density function for poisson distribution
 */
external func poissonPDF(lambda: Float64, x: Int64): Float64 {
  return pow(lambda, Float64(x)) * exp(-lambda) / Float64(fac(x))
}

/*
 * Cumulative density function for poisson distribution
 */
external func poissonCDF(lambda: Float64, x: Int64) : Float64{

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += poissonPDF(lambda, i)
  }
  return ans
}


/*
 * Sampling from the poisson distribution
 */
external func poissonSample(m: Random, k: Float64): Int64{

  var a: Float64 = exp(-k)
  var b: Float64 = 1.0
  var u: Float64 = 0.0
  var x: Int64 = 0
  var i: Int64 = 0

  do {
    u = uniformSample(m) //u为0-1之间的随机数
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

external func testPoisson() {
  // //泊松分布的密度函数测试
  // print("poissonPDF(2.0, 1) = ${poissonPDF(2.0, 1)}\n")
  // print("poissonPDF(2.0, 2) = ${poissonPDF(2.0, 2)}\n")
  // print("poissonPDF(2.0, 3) = ${poissonPDF(2.0, 3)}\n")
  // print("poissonPDF(2.0, 4) = ${poissonPDF(2.0, 4)}\n")
  // print("poissonPDF(2.0, 5) = ${poissonPDF(2.0, 5)}\n")

  // Test for CDF of Poisson distribution
  print("poissonCDF test:\n")
  assertApproxEqual(poissonCDF(2.0, 1), 0.40600584970983794, atol:1e-13)
  assertApproxEqual(poissonCDF(2.0, 2), 0.6766764161830634,  atol:1e-13)
  assertApproxEqual(poissonCDF(2.0, 3), 0.857123460498547,   atol:1e-13)
  assertApproxEqual(poissonCDF(2.0, 4), 0.9473469826562889,  atol:1e-13)
  assertApproxEqual(poissonCDF(2.0, 5), 0.9834363915193856,  atol:1e-13)
}


// external func testSamplePoisson() {
//   // Test for sampling from Poisson distribution
//   print("poisson sample test:\n")
//   for(i in 0..10) {
//     print("Poissin distribution sample: poissonSample(2.0) = ${poissonSample(2.0)}\n")
//   }
// }
