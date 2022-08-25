package stats.continuous

from std import unittest.*
from std import unittest.testmacro.*
from std import math.*

import stats.normal.normalCDF

/*
 * Log of Probability density function
 */
public func klaplace_asymmetricLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    var res = 0.0
    if (k <= 0.0) {
        throw IllegalArgumentException("klaplace_asymmetricLogPDF: shape parameter out of bound.")
    }

    let temp = -log(k + 1.0 / k)
    if (y >= 0.0) {
        res = -k * y + temp
    } else {
        res = y / k + temp
    }
    return res - log(scale)
}

/*
 * Probability density function
 */
public func klaplace_asymmetricPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("klaplace_asymmetricPDF: shape parameter out of bound.")
    }

    return exp(klaplace_asymmetricLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func klaplace_asymmetricCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("klaplace_asymmetricCDF: shape parameter out of bound.")
    }
    var res = 0.0
    let k_ = 1.0 / k
    let n = k + k_

    if (y >= 0.0) {
        res = 1.0 - exp(-y * k) * (k_ / n)
    } else {
        res = exp(y * k_) * (k / n)
    }

    return res
}

/*
 * Log of Cumulative probability density function
 */
public func klaplace_asymmetricLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (k <= 0.0) {
        throw IllegalArgumentException("klaplace_asymmetricLogCDF: shape parameter out of bound.")
    }

    let temp = klaplace_asymmetricCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("klaplace_asymmetricLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func klaplace_asymmetricPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("klaplace_asymmetricPPF: quantile out of bound.")
    }

    if (k <= 0.0) {
        throw IllegalArgumentException("klaplace_asymmetricPPF: shape parameter out of bound.")
    }
    var res = 0.0
    let k_ = 1.0 / k
    let n = k + k_

    if (q >= k / n) {
        res = -log((1.0 - q) * n * k) * k_
    } else {
        res = log(q * n / k) * k
    }

    return res * scale + loc
}

@Test
public class TestKlaplaceAsymmetric {
    @TestCase
    func testKlaplace_asymmetric(): Unit {
        @Assert(approxEqual(klaplace_asymmetricLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -2.6094379124341005, atol:1e-13))
        @Assert(approxEqual(klaplace_asymmetricLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -0.0764231451211633, atol:1e-13)) 
        @Assert(approxEqual(klaplace_asymmetricPPF(0.2, 2.0, loc: 1.0, scale: 2.0),    -4.545177444479562,  atol:1e-13)) 
    }
}
