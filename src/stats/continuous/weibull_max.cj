package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func weibull_maxLogPDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y >= 0.0) {
        throw IllegalArgumentException("weibull_maxLogPDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("weibull_maxLogPDF: shape parameter out of bound.")
    }

    return log(c) + (c - 1.0) * log(-y) - pow(-y, c)  - log(scale)
}

/*
 * Probability density function
 */
public func weibull_maxPDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y >= 0.0) {
        throw IllegalArgumentException("weibull_maxPDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("weibull_maxPDF: shape parameter out of bound.")
    }

    return exp(weibull_maxLogPDF(x, c, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func weibull_maxCDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y >= 0.0) {
        throw IllegalArgumentException("weibull_maxCDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("weibull_maxCDF: shape parameter out of bound.")
    }

    let temp = -pow(-y, c)
    return exp(temp)
}

/*
 * Log of Cumulative probability density function
 */
public func weibull_maxLogCDF(x: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y >= 0.0) {
        throw IllegalArgumentException("weibull_maxLogCDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("weibull_maxLogCDF: shape parameter out of bound.")
    }

    let temp = weibull_maxCDF(x, c, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("weibull_maxCDF: return-value too small.")
    }
    return log(temp)
}


/*
 * ppf
 */
public func weibull_maxPPF(q: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("weibull_maxPPF: quantile out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("weibull_maxPPF: shape parameter out of bound.")
    }

    let temp = - log(q)
    return -pow(temp, 1.0 / c) * scale + loc
}

@Test
public class TestWeibullMax {
    @TestCase
    func testWeibull_max(): Unit {
        @Assert(approxEqual(weibull_maxLogPDF(0.0, 2.0, loc: 1.0, scale: 2.0), -0.9431471805599453, atol:1e-13))
        @Assert(approxEqual(weibull_maxLogCDF(0.0, 2.0, loc: 1.0, scale: 2.0), -0.25,               atol:1e-13))
        @Assert(approxEqual(weibull_maxPPF(0.2, 2.0, loc: 1.0, scale: 2.0),    -1.5372724823590391, atol:1e-13))
    }
}
