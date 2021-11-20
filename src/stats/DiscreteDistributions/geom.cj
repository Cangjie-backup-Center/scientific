/*几何分布
*/

package stats.DiscreteDistributions

import stats.ContinuousDistributions.uniformSample
import Utils.*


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
  for (i in 0..(x + 1)) {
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
