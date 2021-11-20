package stats.ContinuousDistributions

from math import math.*
import stats.Utils.*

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


// func main() {
//     var seed: UInt32 = 1
//     uniformSample(seed)

//     /* Test for generate 10 random uint32 */
//     // for (x in 0..10) {
//     //   let ans = Random.mt19937_next32()
//     // }

//     // for (i in 0..100) {
//     //   let ans = Random.uniform()
//     //   print("${ans}\n")
//     // }
//     for (i in 0..10000) {
//       let ans = exponentialSampleFloat64(0.2)
//       print("${ans},")
//     }
    
// }

