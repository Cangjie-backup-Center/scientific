package stats.discrete

import stats.continuous.uniformSample
import stats.utils.*

/*
 * Probability density function for bernoulli distribution
 */
func bernoulliPDF(k: Int64, n: Int64, p: Float64): Float64 {
  if (k >= 0 && n >= k) {
    return Float64(C(n, k)) * pow(p, Float64(k)) * pow(1.0 - p, Float64(n - k))
  } else {
    return 0.0; // Input not in valid range
  }
}

/*
 * Cumulative density function for bernoulli distribution
 */
func bernoulliCDF(x: Int64, n: Int64, p: Float64): Float64{
  if (x < 0) {
    return 0.0
  }
  if (x > n) {
    return 1.0
  }

  var ans: Float64 = 0.0
  for (i in 0..(x + 1)) {
    ans += bernoulliPDF(i, n, p)
  }
  return ans
}

/**
 * Sample the bernoulli distribution n times, return t he sum
 */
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

/**
 * Sample the bernoulli distribution once
 */
external func bernoulliSample(p: Float64) {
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


external func testBernoulli() {
  // Test of bernoulli distribution's PDF
  print("bernoulliPDF test\n")
  print("bernoulliPDF(10, 1, 0.2) = ${bernoulliPDF(10, 1, 0.2)}\n")
  print("bernoulliPDF(10, 2, 0.2) = ${bernoulliPDF(10, 2, 0.2)}\n")
  print("bernoulliPDF(10, 3, 0.2) = ${bernoulliPDF(10, 3, 0.2)}\n")
  print("bernoulliPDF(10, 4, 0.2) = ${bernoulliPDF(10, 4, 0.2)}\n")
  print("bernoulliPDF(10, 5, 0.2) = ${bernoulliPDF(10, 5, 0.2)}\n")

  // Test of bernoulli distribution's CDF
  print("bernouliCDF test\n")
  print("binom(1, 10, 0.2) cdf in python: 0.3758096384,       in cangjie: ${bernoulliCDF(1, 10, 0.2)}\n")
  print("binom(2, 10, 0.2) cdf in python: 0.6777995264000001, in cangjie: ${bernoulliCDF(2, 10, 0.2)}\n")
  print("binom(3, 10, 0.2) cdf in python: 0.8791261184000001, in cangjie: ${bernoulliCDF(3, 10, 0.2)}\n")
  print("binom(4, 10, 0.2) cdf in python: 0.9672065024000001, in cangjie: ${bernoulliCDF(4, 10, 0.2)}\n")
  print("binom(5, 10, 0.2) cdf in python: 0.9936306176,       in cangjie: ${bernoulliCDF(5, 10, 0.2)}\n")

  // Test of sampling from bernoulli distribution
  /*
  print("bernouli sample test:\n")
  for (i in 0..10) {
    print("Bernouli distribution sample: bernoulliSample(0.2, 10) = ${bernoulliSample(0.2, 10)}\n")
  }
  */
}
