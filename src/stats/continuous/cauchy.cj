package stats.continuous

import stats.utils.*
import utils.assertApproxEqual

/*
 * Probability density function for cauchy distribution
 */
external func cauchyPDF(x: Float64, alpha: Float64, beta: Float64): Float64 {
  return beta / (PI64 * (pow(beta, Float64(2)) + pow(x - alpha, Float64(2))))
}

/*
 * Cumulative density function for cauchy distribution
 */
external func cauchyCDF(x: Float64, alpha: Float64, beta: Float64): Float64 {
  return 0.5 + 1.0 / PI64 * atan(x - alpha / beta)
}

/*
 * Sampling from the cauchy distribution
 */
external func cauchySample(alpha: Float64, beta: Float64): Float64 {
  var u: Float64 = uniformSample()
  var x = (alpha - beta) / tan(PI64 * u)
  return x
}

external func testCauchy() {
  // Test cauchy distribution's PDF
  print("cauchyPDF test\n")
  assertApproxEqual(cauchyPDF(-2.0, 0.0, 1.0), 0.06366197723675814, atol:1e-13)
  assertApproxEqual(cauchyPDF(-1.0, 0.0, 1.0), 0.15915494309189535, atol:1e-13)
  assertApproxEqual(cauchyPDF(0.0, 0.0, 1.0),  0.3183098861837907,  atol:1e-13)
  assertApproxEqual(cauchyPDF(1.0, 0.0, 1.0),  0.15915494309189535, atol:1e-13)
  assertApproxEqual(cauchyPDF(2.0, 0.0, 1.0),  0.06366197723675814, atol:1e-13)

  // Test cauchy distribution's CDF
  print("cauchyCDF test\n")
  assertApproxEqual(cauchyCDF(-2.0, 0.0, 1.0), 0.14758361765043326, atol:1e-13)
  assertApproxEqual(cauchyCDF(-1.0, 0.0, 1.0), 0.25,                atol:1e-13)
  assertApproxEqual(cauchyCDF(0.0, 0.0, 1.0),  0.5,                 atol:1e-13)
  assertApproxEqual(cauchyCDF(1.0, 0.0, 1.0),  0.75,                atol:1e-13)
  assertApproxEqual(cauchyCDF(2.0, 0.0, 1.0),  0.8524163823495667,  atol:1e-13)

}

external func testCauchySample() {
  // Test sampling from cauchy distribution
  print("cauchy sample test:\n")
  for(i in 0..10) {
    print("Standard Cauchy distribution sample: cauchySample(0.0, 1.0) = ${cauchySample(0.0, 1.0)}\n")
  }
}