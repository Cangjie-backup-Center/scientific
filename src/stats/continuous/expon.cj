package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func exponLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("exponLogPDF: input value x out of bound.")
    }

    return - y - log(scale)
}

/*
 * Probability density function
 */
public func exponPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("exponPDF: input value x out of bound.")
    }

    return exp(exponLogPDF(x, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func exponCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("exponCDF: input value x out of bound.")
    }

    return 1.0 - exp(-y)
}

/*
 * Log of Cumulative probability density function
 */
public func exponLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("exponLogCDF: input value x out of bound.")
    }

    let temp = exponCDF(x, loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("exponLogCDF: return-value too small.")
    }

    return log(temp)
}

/*
 * ppf
 */
public func exponPPF(q: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("exponPPF: quantile out of bound.")
    }

    let temp = - log(1.0 - q)
    return temp * scale + loc
}


/*
 * Mean
 */
public func exponMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return scale + loc
}

/*
 * Var
 */
public func exponVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return scale * scale
}

/*
 * Std
 */
public func exponStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let temp = exponVar(loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("exponStd: return-value too small.")
    }

    return sqrt(temp)
}

@Test
public class TestExpon {
    @TestCase
    func testExpon(): Unit {
        @Assert(approxEqual(exponLogPDF(2.0, loc: 1.0, scale: 2.0), -1.1931471805599454, atol:1e-13))
        @Assert(approxEqual(exponLogCDF(2.0, loc: 1.0, scale: 2.0), -0.9327521295671886, atol:1e-13))
        @Assert(approxEqual(exponPPF(0.2, loc: 1.0, scale: 2.0),     1.4462871026284194, atol:1e-13))
        @Assert(approxEqual(exponMean(loc: 1.0, scale: 2.0),         3.0,                atol:1e-13)) 
        @Assert(approxEqual(exponVar(loc: 1.0, scale: 2.0),          4.0,                atol:1e-13)) 
    }
}
