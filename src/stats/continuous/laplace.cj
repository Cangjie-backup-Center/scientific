package stats.continuous

import stats.utils.*

/*
 * Probability density function for laplace distribution
 */
external func laplacePDF(x: Float64, lambda: Float64, mu: Float64): Float64 {
  return 1.0 / (2.0 * lambda) * pow(E64, -abs(x - mu) / lambda)
}


/*
 * Cumulative density function for laplace distribution
 */
external func laplaceCDF(x: Float64, lambda: Float64, mu: Float64): Float64{
  if(x < mu) {
    return 0.5 * exp((x - mu) / lambda)
  } else {
    return 1.0 - 0.5 * exp((mu - x) / lambda )
  }
}

// /*
//  * Compute cumulative density between x1, x2
//  */
// func laplaceCDF(lambda: Float64, x1: Float64, x2: Float64): Float64{

//   if (x1 >= x2) {
//     return 0.0  //要求输入的x1 < x2
//   }

//   return laplaceCDF(lambda, x2) - laplaceCDF(lambda, x1)

// }

/*
 * Sampling from the laplace distribution
 */
external func laplaceSample(m: Random, lambda: Float64, mu: Float64): Float64{
  var u1 = uniformSample(m)
  var u2 = uniformSample(m)
  var x: Float64 = 0.0
  if (u1 <= 0.5) {
    x = -lambda * log(1.0 - u2)
  } else {
    x = lambda * log(u2)
  }
  return x + mu
}

external func testLaplace() {
  // Test for PDF of Laplace distribution
  print("laplacePDF test:\n")
  assertApproxEqual(laplacePDF(-2.0, 1.0, 0.0), 0.06766764161830635, atol:1e-13)
  assertApproxEqual(laplacePDF(-1.0, 1.0, 0.0), 0.18393972058572117, atol:1e-13)
  assertApproxEqual(laplacePDF(0.0, 1.0, 0.0),  0.5,                 atol:1e-13)
  assertApproxEqual(laplacePDF(1.0, 1.0, 0.0),  0.18393972058572117, atol:1e-13)
  assertApproxEqual(laplacePDF(2.0, 1.0, 0.0),  0.06766764161830635, atol:1e-13)

  // Test for CDF of Laplace distribution
  print("laplaceCDF test:\n")
  assertApproxEqual(laplaceCDF(-2.0, 1.0, 0.0), 0.06766764161830635, atol:1e-13)
  assertApproxEqual(laplaceCDF(-1.0, 1.0, 0.0), 0.18393972058572117, atol:1e-13)
  assertApproxEqual(laplaceCDF(0.0, 1.0, 0.0),  0.5,                 atol:1e-13)
  assertApproxEqual(laplaceCDF(1.0, 1.0, 0.0),  0.8160602794142788,  atol:1e-13)
  assertApproxEqual(laplaceCDF(2.0, 1.0, 0.0),  0.9323323583816936,  atol:1e-13)

}

// external func testSampleLaplace() {
//   // Test for sampling from Laplace distribution
//   print("laplace sample test:\n")
//   var r: Random = Random()
//   r.setSeed(2)
//   for(i in 0..10) {
//     print("Laplace distribution sample: laplaceSample(1.0, 0.0) = ${laplaceSample(r, 1.0, 0.0)}")
//   }
// }
