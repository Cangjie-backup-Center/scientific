package stats.ContinuousDistributions

import stats.Utils.*

/*
 * Probability density function for laplace distribution
 */
func laplacePDF(lambda: Float64, mu: Float64, x: Float64): Float64 {
  return 1.0 / (2.0 * lambda) * pow(E64, -abs(x - mu) / lambda)
}


/*
 * Cumulative density function for laplace distribution
 */
func laplaceCDF(lambda: Float64, mu: Float64, x: Float64): Float64{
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
external func laplaceSampleFloat64(lambda: Float64): Float64{
  var u1 = uniformSample()
  var u2 = uniformSample()
  var x: Float64 = 0.0
  if (u1 <= 0.5) {
    x = -lambda * log(1.0 - u2)
  } else {
    x = lambda * log(u2)
  }
  return x
}


