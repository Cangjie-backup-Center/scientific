package stats.continuous

from math import math.*
import stats.utils.*

/*
 * Probability density function for exponential distribution
 */
func exponentialPDF(lambda: Float64, x: Float64): Float64 {
  return lambda * pow(E64, -lambda * x)
}

/*
 * Cumulative density function for exponential distribution
 */
func exponentialCDF(lambda: Float64, x: Float64): Float64{
  if (x < 0.0) {
    return 0.0
  }

  return 1.0 - pow(E64, - lambda * x)
}

/*
 * Compute cumulative density between x1, x2
 */
func exponentialCDF(lambda: Float64, x1: Float64, x2: Float64): Float64{

  if (x1 >= x2) {
    return 0.0  //要求输入的x1 < x2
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
external func exponentialSampleFloat64(lambda: Float64): Float64{
  let x: Float64 = uniformSample() //x为0-1之间的随机数
  return - 1.0 / lambda * log(x) 
}

external func testExponential() {

  //指数分布的密度函数测试
  print("exponentialPDF test:\n")
  print("expon(1) pdf in python: 0.36787944117144233;   in cnagjie: ${exponentialPDF(1.0, 1.0)}\n")
  print("expon(2) pdf in python: 0.1353352832366127;    in cnagjie: ${exponentialPDF(1.0, 2.0)}\n")
  print("expon(3) pdf in python: 0.049787068367863944;  in cnagjie: ${exponentialPDF(1.0, 3.0)}\n")
  print("expon(4) pdf in python: 0.01831563888873418;   in cnagjie: ${exponentialPDF(1.0, 4.0)}\n")


  //指数分布取样测试
  print("exponential sample test:\n")
  for(i in 0..10) {
    print("Exponential distribution sample: exponentialSampleFloat64(1.0) = ${exponentialSampleFloat64(1.0)}\n")
  }

}
