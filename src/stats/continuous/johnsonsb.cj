package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import stats.normal.normalPDF
import stats.normal.normalCDF
import stats.normal.normalPPF

/*
 * Log of Probability density function
 */
public func johnsonsbLogPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("johnsonsbLogPDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("johnsonsbLogPDF: shape parameter out of bound.")
    }

    let temp = a + c * log(y / (1.0 - y))
    return log(c) - log(y) -log(1.0 - y) + log(normalPDF(temp)) - log(scale)
}

/*
 * Probability density function
 */
public func johnsonsbPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("johnsonsbPDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("johnsonsbPDF: shape parameter out of bound.")
    }

    return exp(johnsonsbLogPDF(x, a, c, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func johnsonsbCDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("johnsonsbCDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("johnsonsbCDF: shape parameter out of bound.")
    }
    
    let temp = a + c * log(y / (1.0 - y))
    return normalCDF(temp)
}

/*
 * Log of Cumulative probability density function
 */
public func johnsonsbLogCDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (y < 0.0 || y > 1.0) {
        throw IllegalArgumentException("johnsonsbLogCDF: input value x out of bound.")
    }

    if (c <= 0.0) {
        throw IllegalArgumentException("johnsonsbLogCDF: shape parameter out of bound.")
    }

    let temp = johnsonsbCDF(x, a, c, loc: loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("johnsonsbLogCDF: return-value too small.")
    }

    return log(temp)
}

/*
 * PPF
 */
public func johnsonsbPPF(q: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("johnsonsbPPF: quantile out of bound.")
    }

    let r1 = -1.0 / c * (normalPPF(q) - a)
    let res = 1.0 / (1.0 + exp(r1)) 
    return res * scale + loc
}

@Test
public class TestJohnsonsb {
    @TestCase
    func testJohnsonsb(): Unit {
        @Assert(approxEqual(johnsonsbLogPDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -1.1271790639766177,  atol:1e-13))
        @Assert(approxEqual(johnsonsbLogCDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -0.02301290932896349, atol:1e-13)) 
        @Assert(approxEqual(johnsonsbPPF(0.2, 2.0, 3.0, loc: 1.0, scale: 2.0),     1.558893695798598,   atol:1e-6))
    }
}
