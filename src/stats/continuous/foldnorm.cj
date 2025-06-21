package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.normal.*
import scientific.stats.random.*

foreign func erf(t: Float64): Float64

/*
 * Log of Probability density function
 */
public func foldnormLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormLogPDF: shape parameter out of bound.")
    }

    let kpy = k * y
    let temp = 0.5 * (exp(kpy) + exp(-kpy))
    return 0.5 * (log(2.0) - log(Float64.getPI())) + log(temp) - 0.5 * (y * y + k * k) - log(scale)
}

/*
 * Probability density function
 */
public func foldnormPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormPDF: shape parameter out of bound.")
    }

    return exp(foldnormLogPDF(x, k, loc: loc, scale: scale))
}


/*
 * Log of cumulative probability density function
 */
public func foldnormLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormLogCDF: shape parameter out of bound.")
    }

    let temp = foldnormCDF(x, k, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("foldnormLogCDF: return-value too small.")
    }

    return log(temp)
}

/*
 * Cumulative probability density function
 */
public func foldnormCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormCDF: shape parameter out of bound.")
    }

    return normalCDF(y - k) + normalCDF(y + k) - 1.0
}


/*
 * Sample
 */
public func foldnormSample(r: Random, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormSample: shape parameter out of bound.")
    }

    let temp = abs(normalSampleFloat64(r) + k)
    return temp * scale + loc
}


/*
 * Mean
 */
public func foldnormMean(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormMean: shape parameter out of bound.")
    }

    let k2 = k * k
    let temp = exp(-0.5 * k2) / sqrt(2.0 * Float64.getPI())
    let t = unsafe{ erf(k / sqrt(2.0)) }
    return (2.0 * temp + k * t) * scale + loc
}


/*
 * Var
 */
public func foldnormVar(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormVar: shape parameter out of bound.")
    }

    let mu = (foldnormMean(k , loc: loc, scale: scale) - loc) / scale
    return (k * k + 1.0 - mu * mu) * scale * scale
}

/*
 * Std
 */
public func foldnormStd(k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (k <= 0.0) {
        throw IllegalArgumentException("foldnormVar: shape parameter out of bound.")
    }

    let temp = foldnormVar(k ,loc: loc, scale: scale)
    return sqrt(temp)
}

@Test
public class TestFoldnorm {
    @TestCase
    func testFoldnorm(): Unit {
        @Assert(approxEqual(foldnormLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -2.6101577027216454, atol:1e-13))
        @Assert(approxEqual(foldnormLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -2.803501047738798,  atol:1e-13))
        @Assert(approxEqual(foldnormMean(2.0, loc: 1.0, scale: 2.0),         5.033962810467319,  atol:1e-13))
        @Assert(approxEqual(foldnormVar(2.0, loc: 1.0, scale: 2.0),          3.727144043766611,  atol:1e-13))
    }
}
