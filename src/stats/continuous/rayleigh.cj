package stats.continuous

import stats.utils.*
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

external func testRayleigh() {

  //Rayleigh分布的密度函数测试
  print("rayleighPDF test:\n")
  print("rayleigh(1) pdf in python: 0.6065306597126334,    in cangjie: ${rayleighPDF(1.0, 1.0)}\n")
  print("rayleigh(2) pdf in python: 0.2706705664732254,    in cangjie: ${rayleighPDF(1.0, 2.0)}\n")
  print("rayleigh(3) pdf in python: 0.03332698961472693,   in cangjie: ${rayleighPDF(1.0, 3.0)}\n")
  print("rayleigh(4) pdf in python: 0.0013418505116100476, in cangjie: ${rayleighPDF(1.0, 4.0)}\n")
  print("rayleigh(5) pdf in python: 1.863326586039334e-05, in cangjie: ${rayleighPDF(1.0, 5.0)}\n")

  //Rayleigh分布取样测试
  print("rayleigh sample test:\n")
  for(i in 0..10) {
    print("Rayleigh distribution sample: rayleighSample(1.0) = ${rayleighSample(1.0)}\n")
  }
  
}
