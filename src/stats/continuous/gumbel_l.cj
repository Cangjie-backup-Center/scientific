package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func gumbel_lLogPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    return y - exp(y) - log(scale)
}

/*
 * Probability density function
 */
public func gumbel_lPDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    return exp(gumbel_lLogPDF(x, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func gumbel_lCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    let t = -exp(y)
    return 1.0 - exp(t)
}

/*
 * Log of Cumulative probability density function
 */
public func gumbel_lLogCDF(x: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let temp = gumbel_lCDF(x, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("gumbel_lLogCDF: return-value too small.")
    }
    return log(temp)
}

/*
 * ppf
 */
public func gumbel_lPPF(q: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("gumbel_lPPF: quantile out of bound.")
    }

    let res = log(-log(1.0 - q))
    return res * scale + loc
}


/*
 * Mean
 */
public func gumbel_lMean(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return -EULER * scale + loc
}

/*
 * Var
 */
public func gumbel_lVar(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    return Float64.getPI() * Float64.getPI() / 6.0 * scale * scale
}

/*
 * Std
 */
public func gumbel_lStd(loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let temp = gumbel_lVar(loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("gumbel_lStd: return-value too small.")
    }

    return sqrt(temp)
}

@Test
public class TestGumbelL {
    @TestCase
    func testGumbel_l(): Unit {
        @Assert(approxEqual(gumbel_lLogPDF(2.0, loc: 1.0, scale: 2.0), -1.8418684512600736,  atol:1e-13))
        @Assert(approxEqual(gumbel_lLogCDF(2.0, loc: 1.0, scale: 2.0), -0.21355918537343418, atol:1e-13))
        @Assert(approxEqual(gumbel_lPPF(0.2, loc: 1.0, scale: 2.0),    -1.9998799735190311,  atol:1e-13))
        @Assert(approxEqual(gumbel_lMean(loc: 1.0, scale: 2.0),        -0.15443132980306573, atol:1e-13))
        @Assert(approxEqual(gumbel_lVar(loc: 1.0, scale: 2.0),          6.579736267392906,   atol:1e-13))
    }
}
