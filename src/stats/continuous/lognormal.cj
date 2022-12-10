package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import stats.normal.normalCDF
import stats.normal.normalPPF
import stats.normal.normalSampleFloat64

/*
 * Log of Probability density function
 */
public func lognormalLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalLogPDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("lognormalLogPDF: input value out of bound.")
    }

    let res = -log(k) - log(y) - 0.5 * log(2.0 * Float64.PI) - 0.5 * log(y) * log(y) / (k * k)
    return res - log(scale)
}

/*
 * Probability density function
 */
public func lognormalPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalPDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("lognormalPDF: input value out of bound.")
    }

    return exp(lognormalLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func lognormalCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalCDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("lognormalCDF: input value out of bound.")
    }

    let res = normalCDF(log(y) / k)
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func lognormalLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalLogCDF: shape parameter out of bound.")
    }
    if (y <= 0.0) {
        throw IllegalArgumentException("lognormalLogCDF: input value out of bound.")
    }

    let temp = lognormalCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("lognormalLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func lognormalPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("lognormalPPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalPPF: shape parameter out of bound.")
    }

    let res = exp(k * normalPPF(q))
    return res * scale + loc
}


/*
 * Sample
 */
public func lognormalSample(m: Random, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    if (k <= 0.0) {
        throw IllegalArgumentException("lognormalPPF: shape parameter out of bound.")
    }

    let res = exp(k * normalSampleFloat64(m))
    return res * scale + loc
}

@Test
public class TestLogNormal {
    @TestCase
    func testlognormal(): Unit {
        @Assert(approxEqual(lognormalLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.6721423405043931, atol:1e-13))
        @Assert(approxEqual(lognormalLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.0093498741401412, atol:1e-13))
        @Assert(approxEqual(lognormalPPF(0.2, 2.0, loc: 1.0, scale: 2.0),     1.3715412864345824, atol:1e-8))
    }
}
