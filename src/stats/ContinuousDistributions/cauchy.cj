package stats.ContinuousDistributions

import stats.Utils.*

/*
 * Probability density function for cauchy distribution
 */
func cauchyPDF(alpha: Float64, beta: Float64, x: Float64): Float64 {
  return beta / (PI64 * (pow(beta, Float64(2)) + pow(x - alpha, Float64(2))))
}

func cauchyCDF(alpha: Float64, beta: Float64, x: Float64): Float64 {
  return 0.5 + 1.0 / PI64 * atan(x - alpha / beta)
}


external func cauchySample(alpha: Float64, beta: Float64): Float64{
  var u: Float64 = uniformSample()	//均匀分布
	var x = (alpha - beta) / tan(PI64 * u)
  return x
}