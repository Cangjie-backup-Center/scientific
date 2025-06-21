package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

foreign func stdtr(k: Int32, t: Float64): Float64

/*
 * Log of Probability density function
 */
public func tLogPDF(x: Float64, df: Int64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (df <= 0) {
        throw IllegalArgumentException("tLogPDF: freedom parameter df should be positive.")
    }

    if (scale == 0.0) {
        throw IllegalArgumentException("tLogPDF: scale cannot be 0.")
    }
    
    let d = Float64(df)

    return gammaLog((d + 1.0) * 0.5) - gammaLog(d * 0.5) - 0.5 * (log(Float64.getPI()) + log(d)) - 0.5 * (d + 1.0) * log(1.0 + y * y / d) - log(scale)
}


/*
 * Probability density function
 */
public func tPDF(x: Float64, df: Int64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (scale == 0.0) {
        throw IllegalArgumentException("tPDF: scale cannot be 0.")
    }
    if (df <= 0) {
        throw IllegalArgumentException("tPDF: freedom parameter df should be positive.")
    }

    return exp(tLogPDF(x, df, loc: loc, scale: scale))
}

public func tCDF(x: Float64, df: Int64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    // It seems stdtr behaves strangely on negative y. We use
    // values on positive y instead.
    if (y < 0.0) {
        return unsafe { 1.0 - stdtr(Int32(df), -y) }
    } else {
        return unsafe { stdtr(Int32(df), y) }
    }
}

/*
 * Mean of the distribution.
 */
public func tMean(df: Int64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (df < 2 || scale == 0.0) {
        return Float64.Inf    // return infinite
    }

    return loc
}   

/*
 * Var of the distribution.
 */
public func tVar(df: Int64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (df <= 2 || scale == 0.0) {
        return Float64.Inf    // return infinite
    }

    let d = Float64(df)
    return d / (d - 2.0) * scale * scale
}   

@Test
public class TestT {
    @TestCase
    func testT(): Unit {
        @Assert(approxEqual(tLogPDF(1.0, 2, loc: 1.0, scale: 2.0), -1.732867951399863,  atol:1e-10))
        @Assert(approxEqual(tPDF(1.0, 2, loc: 1.0, scale: 2.0),    0.1767766952966369,  atol:1e-10))
        @Assert(approxEqual(tCDF(1.0, 2, loc: 1.0, scale: 2.0),    0.5,                 atol:1e-10))
        @Assert(approxEqual(tCDF(1.5, 2, loc: 1.0, scale: 2.0),    0.5870388279778489,  atol:1e-10))

        @Assert(approxEqual(tCDF(-2.236068, 5), 0.037793408))
        @Assert(approxEqual(tCDF(2.236068, 5),  0.962206591))
        @Assert(approxEqual(tCDF(-2.48869, 3),  0.044293270))
        @Assert(approxEqual(tCDF(2.48869, 3),   0.955706729))

        @Assert(approxEqual(tMean(4, loc: 3.0, scale: 2.0), 3.0, atol:1e-10))
        @Assert(approxEqual(tVar(4, loc: 3.0, scale: 2.0),  8.0, atol:1e-10))
    }
}
