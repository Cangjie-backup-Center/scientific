package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import stats.normal.normalPDF
import stats.normal.normalCDF
import stats.normal.normalPPF

foreign func k1(a: Float64): Float64

/*
 * Log of Probability density function
 */
public func norminvgaussLogPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (a <= 0.0 || a < abs(c)) {
        throw IllegalArgumentException("norminvgaussLogCDF: shape parameter out of bound.")
    }
    
    let t = sqrt(1.0 + y * y)
    let temp = unsafe{ k1(a * t) }
    let res = log(a) + log(temp) - log(Float64.PI) - 0.5 * log(1.0 + y * y) + sqrt(a * a - c * c) + c * y
    return res - log(scale)
}

/*
 * Probability density function
 */
public func norminvgaussPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (a <= 0.0 || a < abs(c)) {
        throw IllegalArgumentException("norminvgaussPDF: shape parameter out of bound.")
    }

    let res = exp(norminvgaussLogPDF(x, a, c, loc: loc, scale: scale))
    return res
}

@Test
public class TestNorminvgauss {
    @TestCase
    func testNorminvgauss(): Unit {
        @Assert(approxEqual(norminvgaussLogPDF(2.0, 1.0, 0.5, loc: 1.0, scale: 2.0), -1.5364611583465262, atol:1e-13))
    }
}
