package stats.ContinuousDistributions

import stats.Utils.*
from math import math.*

/*
 * Probability density function for log-norm distribution
 */
func lognormPDF(sigma: Float64, u: Float64, x: Float64): Float64 {
  return 1.0 / (x * sqrt(2.0 * PI64) * sigma) * pow(E64, -(log(x) - u) / (2.0 * pow(sigma, 2.0))) 
}

// external func lognormSample(sigma: Float64, u:Float64): Float64{

//   var y: Float64 = norm(u, sigma) //正态分布取样

//   var x: Float64 = pow(E64, y)
// 	return x
// }
