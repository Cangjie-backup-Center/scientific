/*几何分布
*/

package stats.discrete

import stats.continuous.uniformSample
import stats.utils.*


/*
 * Probability density function for geom distribution
 */
func geomPDF(p: Float64, x: Int64): Float64 {
  return pow(1.0 - p, Float64(x - 1)) * p
}

/*
 * Cumulative density function for geom distribution
 */
func geomCDF(p: Float64, x: Int64) : Float64{

  var ans: Float64 = 0.0
  for (i in 1..(x + 1)) {
    ans += geomPDF(p, i)
  }
  return ans
}

/*
 * Sampling from the geom distribution
 */
external func geomSampleUInt64(p: Float64): Int64{
  var ans = 0
  var u:Float64 = 0.0
  do {
    u = uniformSample()  //0-1之间随机数
    ans++
  } while (u < p)

  return ans
}

external func testGeom() {

  // //几何分布的密度函数测试
  // print("geomPDF(0.2, 1) = ${geomPDF(0.2, 1)}\n")
  // print("geomPDF(0.2, 5) = ${geomPDF(0.2, 5)}\n")
  // print("geomPDF(0.2, 7) = ${geomPDF(0.2, 7)}\n")
  // print("geomPDF(0.2, 10) = ${geomPDF(0.2, 10)}\n")
  // print("geomPDF(0.2, 15) = ${geomPDF(0.2, 15)}\n")

  //几何分布的累积密度函数测试
  print("geomCDF test:\n")
  print("geom(1, 0.2) pdf in python: 0.19999999999999998;in cangjie: ${geomCDF(0.2, 1)}\n")
  print("geom(3, 0.2) pdf in python: 0.488;              in cangjie: ${geomCDF(0.2, 3)}\n")
  print("geom(5, 0.2) pdf in python: 0.67232;            in cangjie: ${geomCDF(0.2, 5)}\n")
  print("geom(7, 0.2) pdf in python: 0.7902848;          in cangjie: ${geomCDF(0.2, 7)}\n")
  print("geom(9, 0.2) pdf in python: 0.865782272;        in cangjie: ${geomCDF(0.2, 9)}\n")


  //几何分布取样测试
  print("geom sample test:\n")
  for(i in 0..10) {
    print("Geom distribution sample: geomSampleUInt64(0.2) = ${geomSampleUInt64(0.2)}\n")
  }

}