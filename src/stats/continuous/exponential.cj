package stats.continuous

from std import math.*
import stats.utils.*

/*
 * Probability density function for exponential distribution
 */
external func exponentialPDF(x: Float64, lambda: Float64): Float64 {
  return lambda * pow(E64, -lambda * x)
}

/*
 * Cumulative density function for exponential distribution
 */
external func exponentialCDF(x: Float64, lambda: Float64): Float64{
  if (x < 0.0) {
    return 0.0
  }

  return 1.0 - pow(E64, - lambda * x)
}

/*
 * Compute cumulative density between x1, x2
 */
external func exponentialCDF(lambda: Float64, x1: Float64, x2: Float64): Float64{
  if (x1 >= x2) {
    return 0.0  // Require input to satisfy x1 < x2
  }

  if (x2 <= 0.0) {
    return 0.0
  }

  if (x1 < 0.0 && x2 > 0.0) {
    return exponentialCDF(lambda, x2)
  }

  return exponentialCDF(lambda, x2) - exponentialCDF(lambda, x1)
}

/*
 * Sampling from the exponential distribution
 */
external func exponentialSample(m: Random, lambda: Float64): Float64{
  let x: Float64 = uniformSample(m)
  return - 1.0 / lambda * log(x) 
}

external func testExponential() {
  // Test for PDF of exponential distribution
  print("exponentialPDF test:\n")
  assertApproxEqual(exponentialPDF(1.0, 1.0), 0.36787944117144233,  atol:1e-13)
  assertApproxEqual(exponentialPDF(2.0, 1.0), 0.1353352832366127,   atol:1e-13)
  assertApproxEqual(exponentialPDF(3.0, 1.0), 0.049787068367863944, atol:1e-13)
  assertApproxEqual(exponentialPDF(4.0, 1.0), 0.01831563888873418,  atol:1e-13)
}

// external func testSampleExponential() {
//   // Test for sampling from exponential distribution
//   print("exponential sample test:\n")
//   for(i in 0..10) {
//     print("Exponential distribution sample: exponentialSample(1.0) = ${exponentialSample(1.0)}\n")
//   }
// }
