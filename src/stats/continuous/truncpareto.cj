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
public func truncparetoLogPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    var paramCheck = true
    if (0.0 < a && 1.0 < c) {
        paramCheck = false
    }
    if (paramCheck) {
        throw IllegalArgumentException("truncparetoLogPDF: shape parameter out of bound.")
    }

    let temp = truncparetoPDF(x, a, c, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("truncparetoLogPDF: return-value too small.")
    }

    return log(temp)
}

/*
 * Probability density function
 */
public func truncparetoPDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    var paramCheck = true
    if (0.0 < a && 1.0 < c) {
        paramCheck = false
    }
    if (paramCheck) {
        throw IllegalArgumentException("truncparetoPDF: shape parameter out of bound.")
    }

    let t = 1.0 - pow(c, -a)
    let res = a / t / pow(y, a + 1.0)
    return res / scale
}

/*
 * Cumulative probability density function
 */
public func truncparetoCDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    var paramCheck = true
    if (0.0 < a && 1.0 < c) {
        paramCheck = false
    }
    if (paramCheck) {
        throw IllegalArgumentException("truncparetoLogCDF: shape parameter out of bound.")
    }

    let res = (1.0 - pow(y, -a)) / (1.0 - pow(c, -a))
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func truncparetoLogCDF(x: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    var paramCheck = true
    if (0.0 < a && 1.0 < c) {
        paramCheck = false
    }
    if (paramCheck) {
        throw IllegalArgumentException("truncparetoCDF: shape parameter out of bound.")
    }

    let temp = truncparetoCDF(x, a, c, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("truncparetoCDF: return-value too small.")
    }

    return log(temp)
}

/*
 * PPF
 */
public func truncparetoPPF(q: Float64, a: Float64, c: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    var paramCheck = true
    if (0.0 < a && 1.0 < c) {
        paramCheck = false
    }
    if (paramCheck) {
        throw IllegalArgumentException("truncparetoPPF: shape parameter out of bound.")
    }
    
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("truncparetoPPF: quantile out of bound.")
    }

    let t = 1.0 - (1.0 - pow(c, -a)) * q
    let res = pow(t, -1.0 / a)
    return res * scale + loc
}

@Test
public class TestTruncPareto {
    @TestCase
    func testTruncpareto(): Unit {
        @Assert(approxEqual(truncparetoLogPDF(2.0, 1.0, 2.0, loc: 1.0, scale: 2.0), -0.2623642644674911,  atol:1e-13))
        @Assert(approxEqual(truncparetoLogCDF(2.0, 1.0, 2.0, loc: 1.0, scale: 2.0), -0.48550781578170077, atol:1e-13))
        @Assert(approxEqual(truncparetoPPF(0.2, 1.0, 2.0, loc: 1.0, scale: 2.0),     1.46,                atol:1e-6))
    }
}
