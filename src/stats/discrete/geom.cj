/*几何分布
*/

package stats.discrete

import stats.continuous.uniformSample
import stats.utils.*
import numbers.assertApproxEqual


/*
 * Probability density function for geom distribution
 */
external func geomPDF(p: Float64, x: Int64): Float64 {
  return pow(1.0 - p, Float64(x - 1)) * p
}

/*
 * Cumulative density function for geom distribution
 */
external func geomCDF(p: Float64, x: Int64) : Float64{

  var ans: Float64 = 0.0
  for (i in 1..(x + 1)) {
    ans += geomPDF(p, i)
  }
  return ans
}

/*
 * Sampling from the geom distribution
 */
external func geomSample(m: Random, p: Float64): Int64{
  var ans = 0
  var u:Float64 = 0.0
  do {
    u = uniformSample(m)  //0-1之间随机数
    ans++
  } while (u > p)

  return ans
}

external func testGeom() {

  // //几何分布的密度函数测试
  // print("geomPDF(0.2, 1) = ${geomPDF(0.2, 1)}\n")
  // print("geomPDF(0.2, 5) = ${geomPDF(0.2, 5)}\n")
  // print("geomPDF(0.2, 7) = ${geomPDF(0.2, 7)}\n")
  // print("geomPDF(0.2, 10) = ${geomPDF(0.2, 10)}\n")
  // print("geomPDF(0.2, 15) = ${geomPDF(0.2, 15)}\n")

  // Test for CDF of geometric distribution
  print("geomCDF test:\n")
  assertApproxEqual(geomCDF(0.2, 1), 0.2,         atol:1e-13)
  assertApproxEqual(geomCDF(0.2, 3), 0.488,       atol:1e-13)
  assertApproxEqual(geomCDF(0.2, 5), 0.67232,     atol:1e-13)
  assertApproxEqual(geomCDF(0.2, 7), 0.7902848,   atol:1e-13)
  assertApproxEqual(geomCDF(0.2, 9), 0.865782272, atol:1e-13)
}


// external func testSampleGeom() {
//   //几何分布取样测试
//   print("geom sample test:\n")
//   for(i in 0..10) {
//     print("Geom distribution sample: geomSample(0.2) = ${geomSample(0.2)}\n")
//   }
// }