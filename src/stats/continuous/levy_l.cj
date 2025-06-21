package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.normal.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func levy_lLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale   

    if (y > 0.0) {
        throw IllegalArgumentException("levy_lLogPDF: input value out of bound.")
    }

    let y_ = abs(y)
    let temp = 1.0 / y_ + log(2.0 * Float64.getPI()) + 3.0 * log(y_)
    let res = -0.5 * temp
    return res - log(scale)
}

/*
 * Probability density function
 */
public func levy_lPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y > 0.0) {
        throw IllegalArgumentException("levy_lPDF: input value out of bound.")
    }

    let temp = levy_lLogPDF(x, loc: loc, scale: scale)
    return exp(temp)
}


/*
 * Cumulative probability density function
 */
public func levy_lCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y > 0.0) {
        throw IllegalArgumentException("levy_lCDF: input value out of bound.")
    }

    let y_ = abs(y)
    let res = 2.0 * normalCDF(1.0 / sqrt(y_)) - 1.0
    return res
}


/*
 * Cumulative probability density function
 */
public func levy_lLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y > 0.0) {
        throw IllegalArgumentException("levy_lLogCDF: input value out of bound.")
    }

    let temp = levy_lCDF(x, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("levy_lLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func levy_lPPF(q: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("levy_lPPF: quantile out of bound.")
    }

    let temp = normalPPF(0.5 * (q + 1.0))
    let res = -1.0 / (temp * temp)
    return res * scale + loc
}


/*
 * compute the mean
 */
public func levy_lMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return Float64.Inf
}


/*
 * compute the var
 */
public func levy_lVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return  Float64.Inf
}

/*
 * compute the std
 */
public func levy_lStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return Float64.Inf
}

@Test
public class TestLevyL {
    @TestCase
    func testLevy_l(): Unit {
        @Assert(approxEqual(levy_lLogPDF(1.0, loc: 2.0, scale: 3.0), -1.8696323888706181,  atol:1e-13))
        @Assert(approxEqual(levy_lLogCDF(1.0, loc: 2.0, scale: 3.0), -0.08693630707677388, atol:1e-13))
        @Assert(approxEqual(levy_lPPF(0.7, loc: 2.0, scale: 3.0),    -0.792791174434452,   atol:1e-6))
    }
}
