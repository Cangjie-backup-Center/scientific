package stats.continuous

foreign func genbet (aa:Float32, bb:Float32): Float32
foreign func r8_beta_pdf (alpha:Float64, beta:Float64, rval:Float64): Float64


/*
 * Probability density function for beta distribution
 */
external func betaPDF(alpha:Float64, beta:Float64, rval:Float64): Float64 {
  var ans: Float64 = unsafe {r8_beta_pdf(alpha, beta, rval)}
  return ans
}


/*
 * Cumulative probability density function for beta distribution
 */
// external func betaCDF() {
  
// }


/*
 * Sampling from the beta distribution
 */
external func betaSample(aa:Float32, bb:Float32): Float32
{
  var ans: Float32 = unsafe {genbet (aa, bb)}
  return ans
}

external func testBeta() {
  var ans: Float32 = betaSample(1.0, 2.0)
  print("${ans}\n")
}
