package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func lomaxLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lomaxLogPDF: shape parameter out of bound.")
    }
    if (y < 0.0) {
        throw IllegalArgumentException("lomaxLogPDF: input value out of bound.")
    }

    let res = log(k) - (1.0 + k) * log(1.0 + y)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func lomaxPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lomaxPDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("lomaxPDF: input value out of bound.")
    }

    return exp(lomaxLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func lomaxCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lomaxCDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("lomaxCDF: input value out of bound.")
    }

    let res = 1.0 - exp(-k * log(1.0 + y))
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func lomaxLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lomaxLogCDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("lomaxLogCDF: input value out of bound.")
    }

    let temp = lomaxCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("lomaxLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func lomaxPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("lomaxPPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("lomaxPPF: shape parameter out of bound.")
    }

    let t = -log(1.0 - q) / k
    let res = exp(t) - 1.0
    return res * scale + loc
}

@Test
public class TestLomax {
    @TestCase
    func testLomax(): Unit {
        @Assert(approxEqual(lomaxLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.2163953243244932, atol:1e-13))
        @Assert(approxEqual(lomaxLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -0.587786664902119,  atol:1e-13))
        @Assert(approxEqual(lomaxPPF(0.2, 2.0, loc: 1.0, scale: 2.0),     1.2360679774997896, atol:1e-13))
    }
}
