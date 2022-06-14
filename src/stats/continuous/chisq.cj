package stats.continuous

// foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func genchi (df:Float32): Float32
foreign func r8_chi_pdf (df:Float64, rval:Float64): Float64
foreign func cdfchi (which:CPointer<Int32>, p:CPointer<Float64>, q:CPointer<Float64>, x:CPointer<Float64>,
                    df:CPointer<Float64>, status:CPointer<Int32>, bound:CPointer<Float64>): Float64

/*
 * Probability density function for chi distribution
 */
public func chisqPDF(rval:Float64, df:Float64): Float64 {
  var ans: Float64 = unsafe {r8_chi_pdf(df, rval)}
  return ans
}

/*
 * Cumulative probability density function for chi distribution
 * 
 */
public func chisqCDF(rval:Float64, dff:Float64): Float64 {
  var t1 = unsafe {malloc(UIntNative(8))}
  var df = unsafe { CPointer<Float64>(t1) }
  unsafe {df.write(dff)}

  var t2 = unsafe {malloc(UIntNative(8))}
  var x = unsafe { CPointer<Float64>(t2) }
  unsafe {x.write(rval)}

  var t3 = unsafe {malloc(UIntNative(8))}
  var which = unsafe { CPointer<Int32>(t3) }
  unsafe {which.write(1)}

  var t4 = unsafe {malloc(UIntNative(8))}
  var p = unsafe { CPointer<Float64>(t4) }
  unsafe {p.write(0.0)}

  var t5 = unsafe {malloc(UIntNative(8))}
  var q = unsafe { CPointer<Float64>(t5) }
  unsafe {q.write(0.0)}

  var t6 = unsafe {malloc(UIntNative(8))}
  var status = unsafe { CPointer<Int32>(t6) }
  unsafe {status.write(0)}

  var t7 = unsafe {malloc(UIntNative(8))}
  var bound = unsafe { CPointer<Float64>(t7) }
  unsafe {bound.write(0.0)}

  unsafe {cdfchi (which, p, q, x, df, status, bound)}

  return unsafe {p.read()}
}


public func chisqPPF(pp:Float64, dff:Float64): Float64 {

  var t1 = unsafe {malloc(UIntNative(8))}
  var df = unsafe { CPointer<Float64>(t1) }
  unsafe {df.write(dff)}

  var t2 = unsafe {malloc(UIntNative(8))}
  var x = unsafe { CPointer<Float64>(t2) }
  unsafe {x.write(0.0)}

  var t3 = unsafe {malloc(UIntNative(8))}
  var which = unsafe { CPointer<Int32>(t3) }
  unsafe {which.write(2)}

  var t4 = unsafe {malloc(UIntNative(8))}
  var p = unsafe { CPointer<Float64>(t4) }
  unsafe {p.write(pp)}

  var t5 = unsafe {malloc(UIntNative(8))}
  var q = unsafe { CPointer<Float64>(t5) }
  unsafe {q.write(1.0 - pp)}

  var t6 = unsafe {malloc(UIntNative(8))}
  var status = unsafe { CPointer<Int32>(t6) }
  unsafe {status.write(0)}

  var t7 = unsafe {malloc(UIntNative(8))}
  var bound = unsafe { CPointer<Float64>(t7) }
  unsafe {bound.write(0.0)}

  unsafe {cdfchi (which, p, q, x, df, status, bound)}

  return unsafe {x.read()}
}


/*
 * Sampling from the chi distribution
 */
public func chisqSample(df:Float32): Float32
{
    var ans: Float32 = unsafe {genchi (df)}
    return ans
}

/*
  from scipy.stats import chi2
  print(chi2.pdf(1, 2))
  
  print()
  print(chi2.cdf(1, 2))

  print()
  print(chi2.ppf(0.1, 2))
*/
public func testChisq() {

  // print("begin ChisqPDF test\n")
  // assertApproxEqual(chisqPDF(1.0, 2.0), 0.3032653298563167,      atol:1e-15)
  // print("ChisqPDF test end\n")


  // print("begin ChisqCDF test\n")
  // assertApproxEqual(chisqCDF(1.0, 2.0), 0.3934693402873665,      atol:1e-6)
  // print("ChisqCDF test end\n")

  
  // print("begin ChisqPPF test\n")
  // assertApproxEqual(chisqPPF(0.1, 2.0), 0.21072103131565276,   atol:1e-6)
  // print("ChisqPPF test end\n")
}