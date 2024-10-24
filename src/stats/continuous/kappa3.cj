package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func kappa3LogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("kappa3LogPDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("kappa3LogPDF: input value out of bound.")
    }

    let temp = log(k) - (k + 1.0) / k * log(k + pow(y, k))
    return temp - log(scale)
}

/*
 * Probability density function
 */
public func kappa3PDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("kappa3PDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("kappa3PDF: input value out of bound.")
    }

    return exp(kappa3LogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func kappa3CDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("kappa3CDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("kappa3CDF: input value out of bound.")
    }

    let t = k + pow(y, k)
    let res = y * pow(t, -1.0 / k)
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func kappa3LogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("kappa3LogCDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("kappa3LogCDF: input value out of bound.")
    }

    let temp = kappa3CDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("kappa3LogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func kappa3PPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("kappa3PPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("kappa3LogCDF: shape parameter out of bound.")
    }

    let temp = k / (pow(q, -k) - 1.0)
    let res = pow(temp , 1.0 / k)
    return res * scale + loc
}

@Test
public class TestKappa3 {
    @TestCase
    func testKappa3(): Unit {
        @Assert(approxEqual(kappa3LogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.2163953243244932, atol:1e-13))
        @Assert(approxEqual(kappa3LogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.0986122886681098, atol:1e-13)) 
        @Assert(approxEqual(kappa3PPF(0.2, 2.0, loc: 1.0, scale: 2.0),     1.5773502691896257, atol:1e-13)) 
    }
}
