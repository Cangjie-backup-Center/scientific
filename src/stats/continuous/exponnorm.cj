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
public func exponnormLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormLogPDF: shape parameter out of bound.")
    }

    let invk = 1.0 / k
    let exparg = invk * (0.5 * invk - y)
    return exparg + log(normalCDF(y - invk)) - log(k) - log(scale)
}

/*
 * Probability density function
 */
public func exponnormPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormPDF: shape parameter out of bound.")
    }

    return exp(exponnormLogPDF(x, k, loc: loc, scale: scale))
}


/*
 * Log of cumulative probability density function
 */
public func exponnormLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormLogCDF: shape parameter out of bound.")
    }

    let temp = exponnormCDF(x, k, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("exponnormLogCDF: return-value too small.")
    }

    return log(temp)
}

/*
 * Cumulative probability density function
 */
public func exponnormCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormCDF: shape parameter out of bound.")
    }

    let invk = 1.0 / k
    let expval = invk * (0.5 * invk - y)
    let logprod = expval + log(normalCDF(y - invk))
    return normalCDF(y) - exp(logprod)
}


/*
 * Sample
 */
public func exponnormSample(r: Random, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormSample: shape parameter out of bound.")
    }

    let r1 = exponentialSample(r, 1.0) * k
    let r2 = normalSampleFloat64(r, 0.0, 1.0)
    return r1 + r2
}


/*
 * Mean
 */
public func exponnormMean(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormMean: shape parameter out of bound.")
    }

    return k * scale + loc
}


/*
 * Var
 */
public func exponnormVar(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormVar: shape parameter out of bound.")
    }

    let temp = k * k
    return (1.0 + temp) * scale * scale
}

/*
 * Std
 */
public func exponnormStd(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("exponnormVar: shape parameter out of bound.")
    }

    let temp = exponnormVar(k ,loc: loc, scale: scale)
    return sqrt(temp)
}

@Test
public class TestExponNorm {
    @TestCase
    func testExponnorm(): Unit {
        @Assert(approxEqual(exponnormLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -2.2044415416798357, atol:1e-13))
        @Assert(approxEqual(exponnormLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.385438687386238,  atol:1e-13))
        @Assert(approxEqual(exponnormMean(2.0, loc: 1.0, scale: 2.0),         5.0,                atol:1e-13))
        @Assert(approxEqual(exponnormVar(2.0, loc: 1.0, scale: 2.0),          20.0,               atol:1e-13))
    }
}
