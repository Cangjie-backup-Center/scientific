package stats.continuous

import stats.utils.*
import stats.normal.*
from std import math.*

/*
 * Probability density function for log-normaml distribution
 */
func lognormalPDF(sigma: Float64, u: Float64, x: Float64): Float64 {
  if(x <= 0.0) {
    return 0.0
  } else {
    return 1.0 / (x * sqrt(2.0 * PI64) * sigma) * pow(E64, -(log(x) - u) / (2.0 * pow(sigma, 2.0))) 
  }
}

// external func lognormmalSample(sigma: Float64, u:Float64): Float64{

//   var m: Random = Random()
//   m.setSeed(10)
  
//   var y: Float64 = normalSampleFloat64(m, u, sigma) //正态分布取样

//   var x: Float64 = pow(E64, y)

// 	return x
// }

// external func testLognormmal() {

//   //Lognormal分布的密度函数测试
//   assertApproxEqual(LognormalPDF(0.5, 0.0, 1.0), 0.7978845608028654,    1e-13)
//   assertApproxEqual(LognormalPDF(0.5, 0.0, 2.0), 0.15261382604754578,   1e-13)
//   assertApproxEqual(LognormalPDF(0.5, 0.0, 3.0), 0.023794482261436562,  1e-13)
//   assertApproxEqual(LognormalPDF(0.5, 0.0, 4.0), 0.004271843443527012,  1e-13)
//   assertApproxEqual(LognormalPDF(0.5, 0.0, 5.0), 0.0008975784310716646, 1e-13)
  
// }

// external func testSampleLognormal() {
//   //Lognormal分布取样测试
//   for(i in 0..10) {
//     print("Lognormal distribution sample: lognormmalSample(0.5, 0.0) = ${lognormmalSample(0.5, 0.0)}")
//   }
// }
