package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func nakagamiLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("nakagamiLogPDF: shape parameter out of bound.")
    }
    if (y < 0.0) {
        throw IllegalArgumentException("nakagamiLogPDF: input value out of bound.")
    }

    let res = log(2.0) + k * log(k) - gammaLog(k) + (2.0 * k - 1.0) * log(y) - k * y * y 
    return res - log(scale)
}

/*
 * Probability density function
 */
public func nakagamiPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("nakagamiPDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("nakagamiPDF: input value out of bound.")
    }

    return exp(nakagamiLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func nakagamiCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("nakagamiCDF: shape parameter out of bound.")
    }

    if (y <= 0.0) {
        throw IllegalArgumentException("nakagamiCDF: input value out of bound.")
    }

    let res = unsafe{ igam(k, k * y * y) }
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func nakagamiLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("nakagamiLogCDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("nakagamiLogCDF: input value out of bound.")
    }

    let temp = nakagamiCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("nakagamiLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func nakagamiPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("nakagamiPPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("nakagamiPPF: shape parameter out of bound.")
    }

    let t = unsafe{ igami(k, 1.0 - q) }
    let res = sqrt(1.0 / k * t)
    return res * scale + loc
}

@Test
public class TestNakagami {
    @TestCase
    func testNakagami(): Unit {
        @Assert(approxEqual(nakagamiLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.1931471805599454, atol:1e-13))
        @Assert(approxEqual(nakagamiLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -2.405681391360371,  atol:1e-13)) 
        @Assert(approxEqual(nakagamiPPF(0.2, 2.0, loc: 1.0, scale: 2.0),     2.2840469687927967, atol:1e-13)) 
    }
}
