package scientific.stats.discrete

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.continuous.uniformSample
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func bernoulliLogPDF(x: Int64, p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliLogPDF: parameters out of bound.")
    }

    let res = bernoulliPDF(x, p)
    if (res != 0.0) {
        return log(res)
    } else {
        throw IllegalArgumentException("bernoulliLogPDF: bernoulliPDF is 0.")
    }
}


/*
 * Probability density function
 */
public func bernoulliPDF(x: Int64, p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliLogPDF: parameters out of bound.")
    }

    var res = 0.0
    if (x == 0) {
        res = 1.0 - p
    } else if (x == 1) {
        res = p
    }
    return res
}


/*
 * Cumulative probability density function
 */
public func bernoulliCDF(x: Int64, p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliLogPDF: parameters out of bound.")
    }

    var res = 0.0
    if (x < 0) {
        res = 0.0
    } else if (x >= 0 && x < 1) {
        res = 1.0 - p
    } else {
        res = 1.0
    }
    return res 
}


/*
 * Log of cumulative probability density function
 */
public func bernoulliLogCDF(x: Int64, p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliLogPDF: parameters out of bound.")
    }

    let res = bernoulliCDF(x, p)
    if (res != 0.0) {
        return log(res)
    } else {
        throw IllegalArgumentException("bernoulliLogCDF: bernoulliPDF is 0.")
    }
}

public func bernoulliSample(m: Random, p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliSample: parameters out of bound.")
    }

    let t = uniformSample(m, 0.0, 1.0)
    var res = 0.0
    if (t <= p) {
        res = 1.0
    } else {
        res = 0.0
    }
    return res
}

public func bernoulliMean(p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliMean: parameters out of bound.")
    }
    return p
}

public func bernoulliVar(p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliVar: parameters out of bound.")
    }
    return p * (1.0 - p)
}

public func bernoulliStd(p: Float64): Float64 {
    if (p < 0.0 || p > 1.0) {
        throw IllegalArgumentException("bernoulliStd: parameters out of bound.")
    }
    let res = bernoulliVar(p)
    return sqrt(res)
}

@Test
public class TestBernoulli {
    @TestCase
    func testBernoulli(): Unit {
        @Assert(approxEqual(bernoulliPDF(1, 0.2), 0.2, atol:1e-10))
        @Assert(approxEqual(bernoulliCDF(1, 0.2), 1.0, atol:1e-10))
    }
}
