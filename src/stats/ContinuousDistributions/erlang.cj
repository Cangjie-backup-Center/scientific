package stats.ContinuousDistributions

import stats.Utils.*
from math import math.*

/*
 * Probability density function for erlang distribution
 */
func erlangPDF(m: Int64, beta: Float64, x: Float64): Float64 {
  if (x < 0.0) {
		return 0.0
	} else {
	  return pow(beta, Float64(-m)) * pow(x, Float64(m - 1)) / Float64(fac(m - 1)) * pow(E64, - x / beta)
	}
}

external func erlangSample(m: Float64, beta: Float64): Float64{
    var u:Float64 = 1.0
    var x:Float64 = 0.0
    for(i in 0..UInt32(m)) {
			u *= uniformSample()
		}
		x = -beta * log(u)
		return x
}