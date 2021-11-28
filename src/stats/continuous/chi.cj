package stats.continuous

foreign func genchi (df:Float32): Float32
foreign func r8_chi_pdf (df:Float64, rval:Float64): Float64


/*
 * Probability density function for chi distribution
 * 
 */
external func chiPDF(df:Float64, rval:Float64): Float64 {
  var ans: Float64 = unsafe {r8_chi_pdf(alpha, beta, rval)}
  return ans
}

/*
 * Sampling from the chi distribution
 */
external func chiSample(df:Float32): Float32
{
    var ans: Float32 = unsafe {genchi (df)}
    return ans
}