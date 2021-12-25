package stats.continuous

import stats.utils.*
import stats.normal.*
from std import math.*

/*
 * Probability density function for log-normaml distribution
 */
func lognormPDF(x: Float64, sigma: Float64, u: Float64): Float64 {
  if(x <= 0.0) {
    return 0.0
  } else {
    return 1.0 / (x * sqrt(2.0 * PI64) * sigma) * pow(E64, -(log(x) - u) / (2.0 * pow(sigma, 2.0))) 
  }
}

// external func lognormSample(sigma: Float64, u:Float64): Float64{

//   var m: Random = Random()
//   m.setSeed(10)
  
//   var y: Float64 = normalSampleFloat64(m, u, sigma) //正态分布取样

//   var x: Float64 = pow(E64, y)

// 	return x
// }

external func testLognorm() {

  //Lognormal分布的密度函数测试
  assertApproxEqual(lognormPDF(0.5, 0.0, 1.0), 0.7978845608028654,    atol:1e-13)
  assertApproxEqual(lognormPDF(0.5, 0.0, 2.0), 0.15261382604754578,   atol:1e-13)
  assertApproxEqual(lognormPDF(0.5, 0.0, 3.0), 0.023794482261436562,  atol:1e-13)
  assertApproxEqual(lognormPDF(0.5, 0.0, 4.0), 0.004271843443527012,  atol:1e-13)
  assertApproxEqual(lognormPDF(0.5, 0.0, 5.0), 0.0008975784310716646, atol:1e-13)
  
}

// external func testSampleLognorm() {
//   //Lognormal分布取样测试
//   for(i in 0..10) {
//     print("Lognormal distribution sample: lognormSample(0.5, 0.0) = ${lognormSample(0.5, 0.0)}")
//   }
// }
