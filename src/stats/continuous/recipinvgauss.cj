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
public func recipinvgaussLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("recipinvgaussLogPDF: input value out of bound.")
    }

    let res = -0.5 * (log(2.0) + log(Float64.getPI()) + log(y)) - 0.5 * (1.0 - k * y) * (1.0 - k * y) / (k * k * y)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func recipinvgaussPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("recipinvgaussPDF: input value out of bound.")
    }

    return exp(recipinvgaussLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func recipinvgaussCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("recipinvgaussPDF: input value out of bound.")
    }

    let t1 = 1.0 / k - y
    let t2 = 1.0 / k + y
    let t3 = 1.0 / sqrt(y)
    let res = normalCDF(-t1 * t3) - exp(2.0 / k) * normalCDF(-t2 * t3)
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func recipinvgaussLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("recipinvgaussLogCDF: input value out of bound.")
    }

    let temp = recipinvgaussCDF(x, k, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("recipinvgaussLogCDF: return-value too small.")
    }

    return log(temp)
}

@Test
public class TestRecipinvgauss {
    @TestCase
    func testRecipinvgauss(): Unit {
        @Assert(approxEqual(recipinvgaussLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.2655121234846454, atol:1e-13))
        @Assert(approxEqual(recipinvgaussLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.2510357193220976, atol:1e-13))
    }
}
