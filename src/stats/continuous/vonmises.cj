package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

foreign func i0(a: Float64): Float64

/*
 * Log of Probability density function
 */
public func vonmisesLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (k <= 0.0) {
        throw IllegalArgumentException("vonmisesLogPDF: shape parameter out of bound.")
    }
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("vonmisesLogPDF: input value out of bound.")
    }

    let t = unsafe{ i0(k) }
    let res = k * cos(y) - log(2.0 * Float64.getPI()) - log(t)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func vonmisesPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (k <= 0.0) {
        throw IllegalArgumentException("vonmisesPDF: shape parameter out of bound.")
    }
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("vonmisesPDF: input value out of bound.")
    }

    return exp(vonmisesLogPDF(x, k, loc: loc, scale: scale))
}

@Test
public class TestVonMises {
    @TestCase
    func testVonmises(): Unit {
        @Assert(approxEqual(vonmisesLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.5998526646715012, atol:1e-13))
    }
}
