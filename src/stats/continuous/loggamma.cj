package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func loggammaLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("loggammaLogPDF: shape parameter out of bound.")
    }

    let res = k * y - exp(y) - gammaLog(k)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func loggammaPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("loggammaPDF: shape parameter out of bound.")
    }

    return exp(loggammaLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func loggammaCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("loggammaCDF: shape parameter out of bound.")
    }

    let res = unsafe { igam(k, exp(y)) }
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func loggammaLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("loggammaLogCDF: shape parameter out of bound.")
    }

    let temp = loggammaCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("loggammaLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func loggammaPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("loggammaPPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("loggammaPPF: shape parameter out of bound.")
    }

    let t = unsafe { igami(k, 1.0 - q) }
    let res = log(t)
    return res * scale + loc
}


@Test
public class TestLogGamma {
    @TestCase
    func testLoggamma(): Unit {
        @Assert(approxEqual(loggammaLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.3418684512600736, atol:1e-13))
        @Assert(approxEqual(loggammaLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -0.7119988960329651, atol:1e-13)) 
        @Assert(approxEqual(loggammaPPF(0.2, 2.0, loc: 1.0, scale: 2.0),     0.6137727775018318, atol:1e-13)) 
    }
}
