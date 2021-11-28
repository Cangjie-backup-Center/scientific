package stats.continuous

foreign func gengam (aa:Float32, bb:Float32): Float32
foreign func r8_gamma_pdf (beta:Float64, alpha:Float64, rval:Float64): Float64


/*
 * Probability density function for gamma distribution
 * 
 */
external func gammaPDF(beta:Float64, alpha:Float64, rval:Float64): Float64 {
  var ans: Float64 = unsafe {r8_gamma_pdf(beta, alpha, rval)}
  return ans
}

/*
 * Sampling from the gamma distribution
 * GengamSample(a:Float32, r:Float32): (A^R)/Gamma(R) * X^(R-1) * Exp(-A*X)
 */
external func gamSample(aa:Float32, bb:Float32): Float32
{
    var ans: Float32 = unsafe {gengam (aa, bb)}
    return ans
}