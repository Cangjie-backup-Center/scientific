package stats.discrete

import stats.continuous.uniformSample
import stats.utils.*
import stats.random.*
import numbers.assertApproxEqual

/*
 * Probability density function for binom distribution
 */
external func binomPDF(k: Int64, n: Int64, p: Float64): Float64 {
  if (k >= 0 && n >= k) {
    return Float64(comb(n, k)) * pow(p, Float64(k)) * pow(1.0 - p, Float64(n - k))
  } else {
    return 0.0; // Input not in valid range
  }
}

/*
 * Cumulative density function for binom distribution
 */
external func binomCDF(x: Int64, n: Int64, p: Float64): Float64{
  if (x < 0) {
    return 0.0
  }
  if (x > n) {
    return 1.0
  }

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += binomPDF(i, n, p)
  }
  return ans
}

/**
 * Sample the binom distribution n times, return the sum
 */
external func binomSample(m: Random, p: Float64, n: Int64) {
  var ans = 0
  for (i in 0..n) {
    let u:Float64 = uniformSample(m)
    if (u < p) {
      ans++
    }
  }
  return ans
}

/**
 * Sample the binom distribution once
 */
external func binomSample(m: Random, p: Float64) {
  return binomSample(m, p, 1)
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


external func testBinom() {
  // Test of binom distribution's PDF
  // print("binomPDF test\n")
  // print("binomPDF(10, 1, 0.2) = ${binomPDF(10, 1, 0.2)}\n")
  // print("binomPDF(10, 2, 0.2) = ${binomPDF(10, 2, 0.2)}\n")
  // print("binomPDF(10, 3, 0.2) = ${binomPDF(10, 3, 0.2)}\n")
  // print("binomPDF(10, 4, 0.2) = ${binomPDF(10, 4, 0.2)}\n")
  // print("binomPDF(10, 5, 0.2) = ${binomPDF(10, 5, 0.2)}\n")

  // Test of binom distribution's CDF
  print("binomCDF test\n")
  assertApproxEqual(binomCDF(1, 10, 0.2), 0.3758096384,       atol:1e-13)
  assertApproxEqual(binomCDF(2, 10, 0.2), 0.6777995264000001, atol:1e-13)
  assertApproxEqual(binomCDF(3, 10, 0.2), 0.8791261184000001, atol:1e-13)
  assertApproxEqual(binomCDF(4, 10, 0.2), 0.9672065024000001, atol:1e-13)
  assertApproxEqual(binomCDF(5, 10, 0.2), 0.9936306176,       atol:1e-13)

}

// external func testSampleBinom() {
//   // Test of sampling from binom distribution
//   print("binom sample test:\n")
//   for (i in 0..10) {
//     print("Binom distribution sample: binomSample(0.2, 10) = ${binomSample(0.2, 10)}\n")
//   }

// }
