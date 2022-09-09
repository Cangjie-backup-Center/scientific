package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

/*
 * Log of Probability density function
 */
public func vonmises_lineLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (k <= 0.0) {
        throw IllegalArgumentException("vonmises_lineLogPDF: shape parameter out of bound.")
    }
    if (y < -PI64 || y > PI64) {
        throw IllegalArgumentException("vonmises_lineLogPDF: input value out of bound.")
    }

    let t = unsafe{ i0(k) }
    let res = k * cos(y) - log(2.0 * PI64) - log(t)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func vonmises_linePDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (k <= 0.0) {
        throw IllegalArgumentException("vonmises_linePDF: shape parameter out of bound.")
    }
    if (y < -PI64 || y > PI64) {
        throw IllegalArgumentException("vonmises_linePDF: input value out of bound.")
    }

    return exp(vonmises_lineLogPDF(x, k, loc: loc, scale: scale))
}

@Test
public class TestVonMisesLine {
    @TestCase
    func testVonmises_line(): Unit {
        @Assert(approxEqual(vonmises_lineLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.5998526646715012, atol:1e-13))
    }
}
