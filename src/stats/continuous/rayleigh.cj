package stats.continuous

import stats.utils.*
from std import math.*

/*
 * Probability density function for rayleigh distribution
 */
external func rayleighPDF(x: Float64, sigma: Float64): Float64 {
  return x / (sigma * sigma) * exp(- x * x / (2.0 * sigma * sigma))
}

external func rayleighSample(m: Random, sigma: Float64): Float64{
    var u:Float64 = uniformSample(m)
    var x:Float64 = - 2.0 * log(u)
    x = sigma * sqrt(x)
    return x
}

external func testRayleigh() {
  // Test for PDF of Rayleigh distribution
  print("rayleighPDF test:\n")
  assertApproxEqual(rayleighPDF(1.0, 1.0), 0.6065306597126334,    atol:1e-13)
  assertApproxEqual(rayleighPDF(2.0, 1.0), 0.2706705664732254,    atol:1e-13)
  assertApproxEqual(rayleighPDF(3.0, 1.0), 0.03332698961472693,   atol:1e-13)
  assertApproxEqual(rayleighPDF(4.0, 1.0), 0.0013418505116100476, atol:1e-13)
  assertApproxEqual(rayleighPDF(5.0, 1.0), 1.863326586039334e-05, atol:1e-13)
}

// external func testSampleRayleigh() {
//   // Test for sample of Rayleigh distribution
//   print("rayleigh sample test:\n")
//   for(i in 0..10) {
//     print("Rayleigh distribution sample: rayleighSample(1.0) = ${rayleighSample(1.0)}\n")
//   }
// }
