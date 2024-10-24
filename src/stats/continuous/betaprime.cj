package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func betaprimeLogPDF(x: Float64, a: Float64, b: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: input value x out of bound.")
    }

    if (a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    return (a - 1.0) * log(y) - (a + b) * log(1.0 + y) - betaLog(a, b) - log(scale)
}


/*
 * Probability density function
 */
public func betaprimePDF(x: Float64, a: Float64, b: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: input value x out of bound.")
    }

    if (a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    return exp(betaprimeLogPDF(x, a, b, loc: loc, scale: scale))
}


/*
 * Sample
 */
public func betaprimeSample(r: Random, a: Float64, b: Float64): Float64 {
    if (a <= 0.0 || b <= 0.0) {
        throw IllegalArgumentException("betaprimeLogPDF: shape parameter out of bound.")
    }

    let r1 = gamSample(r, a)
    let r2 = gamSample(r, b)

    return r1 / r2
}


@Test
public class TestBetaPrime {
    @TestCase
    func testBetaprime(): Unit {
        @Assert(approxEqual(betaprimeLogPDF(3.0, 2.0, 2.0, loc: 2.0, scale: 2.0), -1.2163953243244934, atol:1e-13))
        @Assert(approxEqual(betaprimePDF(3.0, 2.0, 2.0, loc: 2.0, scale: 2.0),     0.2962962962962963, atol:1e-13))
    }
}
