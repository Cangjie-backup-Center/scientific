package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func skewcauchyLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= -1.0 || k >= 1.0) {
        throw IllegalArgumentException("skewcauchyLogPDF: shape parameter out of bound.")
    }

    let temp = skewcauchyPDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("skewcauchyLogPDF: return-value too small.")
    }
    return log(temp)
}

/*
 * Probability density function
 */
public func skewcauchyPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= -1.0 || k >= 1.0) {
        throw IllegalArgumentException("skewcauchyPDF: shape parameter out of bound.")
    }

    var t = 0.0
    if (y > 0.0) {
        t = 1.0
    } else if (y < 0.0) {
        t = -1.0
    }

    let res = 1.0 / Float64.getPI() / (1.0 + y * y / pow(k * t + 1.0, 2.0))
    return res / scale
}

/*
 * Cumulative probability density function
 */
public func skewcauchyCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= -1.0 || k >= 1.0) {
        throw IllegalArgumentException("skewcauchyPDF: shape parameter out of bound.")
    }

    var res = 0.0
    if (y <= 0.0) {
        res = 0.5 * (1.0 - k) + (1.0 - k) / Float64.getPI() * atan(y / (1.0 - k))
    } else {
        res = 0.5 * (1.0 - k) + (1.0 + k) / Float64.getPI() * atan(y / (1.0 + k))
    }
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func skewcauchyLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= -1.0 || k >= 1.0) {
        throw IllegalArgumentException("skewcauchyLogCDF: shape parameter out of bound.")
    }

    let temp = skewcauchyCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("skewcauchyLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func skewcauchyPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("skewcauchyPPF: quantile out of bound.")
    }

    if (k <= -1.0 || k >= 1.0) {
        throw IllegalArgumentException("skewcauchyPPF: shape parameter out of bound.")
    }

    var res = 0.0
    if (q < skewcauchyCDF(0.0, k)) {
        res = tan(Float64.getPI() / (1.0 - k) * (q - 0.5 * (1.0 - k))) * (1.0 - k)
    } else {
        res = tan(Float64.getPI() / (1.0 + k) * (q - 0.5 * (1.0 - k))) * (1.0 + k)
    }
    return res * scale + loc
}


@Test
public class TestSkewCauchy {
    @TestCase
    func testSkewcauchy(): Unit {
        @Assert(approxEqual(skewcauchyLogPDF(2.0, 0.5, loc: 1.0, scale: 2.0), -1.9432375820671717, atol:1e-13))
        @Assert(approxEqual(skewcauchyLogCDF(2.0, 0.5, loc: 1.0, scale: 2.0), -0.9072701065178203, atol:1e-13))
        @Assert(approxEqual(skewcauchyPPF(0.2, 0.5, loc: 1.0, scale: 2.0),     0.6750803037670938, atol:1e-6))
    }
}
