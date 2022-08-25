package stats.discrete

from std import unittest.*
from std import unittest.testmacro.*

import numbers.approxEqual
import stats.continuous.betaLog
import stats.random.*
import stats.utils.comb

/*
 * Log of Probability density function
 */
public func dlaplaceLogPDF(x: Int64, a: Float64): Float64 {
    if (a <= 0.0) {
        throw IllegalArgumentException("dlaplaceLogPDF: parameters out of bound.")
    }

    let x_f = Float64(x)
    let t = tanh(a * 0.5)
    let res = log(t) - a * abs(x_f)
    return res
}


/*
 * Probability density function
 */
public func dlaplacePDF(x: Int64, a: Float64): Float64 {
    if (a <= 0.0)  {
        throw IllegalArgumentException("dlaplacePDF: parameters out of bound.")
    }

    let res = dlaplaceLogPDF(x, a)
    return exp(res)
}


/*
 * Cumulative probability density function
 */
public func dlaplaceCDF(x: Int64, a: Float64): Float64 {
    if (a <= 0.0)  {
        throw IllegalArgumentException("dlaplaceCDF: parameters out of bound.")
    }

    let x_f = Float64(x)
    var res = 0.0
    
    if (x >= 0) {
        res = 1.0 - exp(-a * x_f) / (exp(a) + 1.0)
    } else {
        res = exp(a * (x_f + 1.0)) / (exp(a) + 1.0)
    }
    return res 
}


/*
 * Log of cumulative probability density function
 */
public func dlaplaceLogCDF(x: Int64, a: Float64): Float64 {
    if (a <= 0.0)  {
        throw IllegalArgumentException("dlaplaceLogCDF: parameters out of bound.")
    }

    let res = dlaplaceCDF(x, a)
    if (res < 0.000001) {
        throw IllegalArgumentException("dlaplaceLogCDF: return-value too small.")
    }

    return log(res)
}


@Test
public class TestDlaplace {
    @TestCase
    func testDlaplace(): Unit {
        @Assert(approxEqual(dlaplacePDF(2, 0.2), 0.06680945474528024, atol:1e-13))
        @Assert(approxEqual(dlaplaceCDF(2, 0.2), 0.6982447043548204,  atol:1e-8))
    }
}
