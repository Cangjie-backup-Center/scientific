package stats.normal

from std import math.*
import stats.random.Random
import numbers.assertApproxEqual


/*
Reference [1]: The Truncated Normal Distribution
https://people.sc.fsu.edu/~jburkardt/presentations/truncated_normal.pdf
*/

/*
 * Probability density function for normal distribution
 */
external func normalPDF(x: Float64): Float64 {
  return 1.0/sqrt(2.0*PI64) * exp(-x*x/2.0)
}

/*
 * Cumulative density function for normal distribution
 */
external func normalCDF(x: Float64): Float64 {
  return (1.0 + erf(x/sqrt(2.0))) / 2.0
}

foreign func malloc(size: UIntNative) : CPointer<Unit>
foreign func ppnd(p: Float64, ifault: CPointer<IntNative>): Float64

/*
 * Percent point function (inverse of cdf) for normal distribution
 */
external func normalPPF(x: Float64): Float64 {
  var p1 = unsafe { malloc(4) }
  var ifault = unsafe { CPointer<IntNative>(p1) }
  
  let v = unsafe { ppnd(x, ifault) }
  let isFault = unsafe { ifault.read() }
  if (isFault == 1) {
    throw IllegalArgumentException("normalPPF: input not between 0 and 1")
  }
  return v
}

/*
 * Sampling from the normal distribution
 */
external func normalSampleFloat64(m: Random): Float64 {
  let p = m.nextDouble()
  return normalPPF(p)
}

/*
 * Probability density function for general normal distribution
 */
@differentiable [except: [x]]
external func normalPDF(x: Float64, mean: Float64, std: Float64): Float64 {
  let temp = 1.0 / sqrt(2.0 * PI64) * exp(-pow(x - mean, 2.0) / (2.0 * pow(std, 2.0)))
  return temp
}

@adjoint [primal: normalPDF]
external func normalPDFAcc(x: Float64, mean: Float64, std: Float64): (Float64)*((Float64) -> Float64*Float64) {
  let temp = 1.0 / sqrt(2.0 * PI64) * exp(-pow(x - mean, 2.0) / (2.0 * pow(std, 2.0)))
  return (
  temp, 
    { dy: Float64 =>
      return (temp * (-(mean - x) / pow(std, 2.0)),  temp * (- 1.0 / std + pow(x - mean, 2.0) / pow(std, 3.0)))
    }
  )
}


/*
 * Cumulative density function for general normal distribution
 */
external func normalCDF(x: Float64, mean: Float64, std: Float64): Float64 {
  let x2 = (x - mean) / std
  return normalCDF(x2)
}

/*
 * Percent point function (inverse of cdf) for general normal distribution
 */
external func normalPPF(x: Float64, mean: Float64, std: Float64): Float64 {
  let v = normalPPF(x)
  return mean + std * v
}

/*
 * Sampling from the general normal distribution
 */
external func normalSampleFloat64(m: Random, mean: Float64, std: Float64): Float64 {
  let p = m.nextDouble()
  return normalPPF(p, mean, std)
}

/*
 * Probability density function for truncated normal distribution
 */
external func truncNormalPDF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64 {
  if (x <= start) {
    return 0.0
  }
  if (x >= end) {
    return 0.0
  }
  
  let p = normalPDF(x, mean, std)
  let cStart = normalCDF(start, mean, std)
  let cEnd = normalCDF(end, mean, std)
  return p / (cEnd - cStart)
}

/*
 * Cumulative density function for truncated normal distribution
 */
external func truncNormalCDF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64 {
  if (x <= start) {
    return 0.0
  }
  if (x >= end) {
    return 1.0
  }

  let cx = normalCDF(x, mean, std)
  let cStart = normalCDF(start, mean, std)
  let cEnd = normalCDF(end, mean, std)
  return (cx - cStart) / (cEnd - cStart)
}

/*
 * Percentage point function (inverse of cdf) for truncated normal distribution
 */
external func truncNormalPPF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64 {
  if (x < 0.0 || x > 1.0) {
    throw IllegalArgumentException("truncNormalPPF: input not between 0 and 1")
  }
  let cStart = normalCDF(start, mean, std)
  let cEnd = normalCDF(end, mean, std)
  let x2 = cStart + x * (cEnd - cStart)
  return normalPPF(x2, mean, std)
}

/*
 * Sampling from the truncated normal distribution
 */
external func truncNormalSampleFloat64(m: Random, mean: Float64, std: Float64, start: Float64, end: Float64): Float64 {
  let p = m.nextDouble()
  return truncNormalPPF(p, mean, std, start, end)
}

external func testNormal() {
  print("    - testNormal\n")
  assertApproxEqual(normalPDF(-2.0, 0.0, 1.0), 0.05399096651318806, atol:1e-13)
  assertApproxEqual(normalPDF(-1.0, 0.0, 1.0), 0.24197072451914337, atol:1e-13)
  assertApproxEqual(normalPDF(0.0,  0.0, 1.0), 0.3989422804014327,  atol:1e-13)
  assertApproxEqual(normalPDF(1.0,  0.0, 1.0), 0.24197072451914337, atol:1e-13)
  assertApproxEqual(normalPDF(2.0,  0.0, 1.0), 0.05399096651318806, atol:1e-13)

  assertApproxEqual(normalCDF(-2.0, 0.0, 1.0), 0.022750131948179195, atol:1e-13)
  assertApproxEqual(normalCDF(-1.0, 0.0, 1.0), 0.15865525393145707,  atol:1e-13)
  assertApproxEqual(normalCDF(0.0,  0.0, 1.0), 0.5,                  atol:1e-13)
  assertApproxEqual(normalCDF(1.0,  0.0, 1.0), 0.8413447460685429,   atol:1e-13)
  assertApproxEqual(normalCDF(2.0,  0.0, 1.0), 0.9772498680518208,   atol:1e-13)

  assertApproxEqual(normalPPF(0.2,  0.0, 1.0), -0.8416212335729142,  atol:1e-6)
  assertApproxEqual(normalPPF(0.4,  0.0, 1.0), -0.2533471031357997,  atol:1e-6)
  assertApproxEqual(normalPPF(0.6,  0.0, 1.0), 0.2533471031357997,   atol:1e-6)
  assertApproxEqual(normalPPF(0.8,  0.0, 1.0), 0.8416212335729143,   atol:1e-6)

  // try {
  //   var res = normalPPF(-1.0)
  // } catch (e : IllegalArgumentException) {
  //   print("normalPPF(-1.0) => ")
  //   print(e.toString() + "\n")  // Why also print RuntimeException?
  // }

  // var m = Random()
  // m.setSeed(10)  // Note: bug when setting seed to 3
  // for (i in 0..5) {
  //   print("normalSampleFloat64() = ${normalSampleFloat64(m)}\n")
  // }

  // print("normalPDF(3.0, 3.0, 2.0) = ${normalPDF(3.0, 3.0, 2.0)}\n")
  // print("normalCDF(3.0, 3.0, 2.0) = ${normalCDF(3.0, 3.0, 2.0)}\n")
  // print("normalCDF(7.0, 3.0, 2.0) = ${normalCDF(7.0, 3.0, 2.0)}\n")
  // print("normalPPF(0.5, 3.0, 2.0) = ${normalPPF(0.5, 3.0, 2.0)}\n")
  // print("normalPPF(0.977, 3.0, 2.0) = ${normalPPF(0.977, 3.0, 2.0)}\n")

  // try {
  //   var res = normalPPF(2.0, 3.0, 2.0)
  // } catch (e : IllegalArgumentException) {
  //   print("normalPPF(2.0, 3.0, 2.0) => ")
  //   print(e.toString() + "\n")
  // }

  // for (i in 0..5) {
  //   print("normalSampleFloat64(3.0, 2.0) = ${normalSampleFloat64(m, 3.0, 2.0)}\n")
  // }

  // Test values from Reference [1], page 20
  // let mean : Float64 = 100.0
  // let std : Float64 = 25.0
  // let start : Float64 = 50.0
  // let end : Float64 = 150.0
  /*
  let xs = Array<Float64>([81.63, 137.962, 122.367, 103.704, 94.899])
  for (x in xs) {
    print("truncNormalPDF(${x}, ${mean}, ${std}, ${start}, ${end}) = ${truncNormalPDF(x, mean, std, start, end)}\n")
  }

  // A little strange that the answer is slightly different from that in the reference
  for (x in xs) {
    print("truncNormalCDF(${x}, ${mean}, ${std}, ${start}, ${end}) = ${truncNormalCDF(x, mean, std, start, end)}\n")
  }

  let ps = [0.218418, 0.956318, 0.829509, 0.561695, 0.415307]
  for (p in ps) {
    print("truncNormalPPF(${p}, ${mean}, ${std}, ${start}, ${end}) = ${truncNormalPPF(p, mean, std, start, end)}\n")
  }

  let psWrong = [-1.0, -0.5, 1.5, 2.0]
  for (p in psWrong) {
    try {
      var res = truncNormalPPF(-1.0, mean, std, start, end)
    } catch (e : IllegalArgumentException) {
      print("truncNormalPPF(${p}, ${mean}, ${std}, ${start}, ${end}) => ")
      print(e.toString() + "\n")
    }
  }

  for (i in 0..5) {
    print("truncNormalSampleFloat64(${mean}, ${std}, ${start}, ${end}) = ${truncNormalSampleFloat64(m, mean, std, start, end)}\n")
  }
  */
}
