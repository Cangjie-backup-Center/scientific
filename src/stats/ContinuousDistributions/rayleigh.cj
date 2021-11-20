package stats.ContinuousDistributions
import stats.Utils.*
from math import math.*

/*
 * Probability density function for rayleigh distribution
 */
func rayleighPDF(sigma: Float64, x: Float64): Float64 {
  return x / (sigma * sigma) * exp(- x * x / (2.0 * sigma * sigma))
}

external func rayleighSample(sigma: Float64): Float64{
    var u:Float64 = uniformSample()
    var x:Float64 = - 2.0 * log(u)
    x = sigma * sqrt(x)
    return x
}
