package scientific.stats.discrete

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.continuous.betaLog
import scientific.stats.utils.comb
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func betabinomLogPDF(x: Int64, n: Int64, a: Float64, b: Float64): Float64 {
    if (n < 0 || x < 0 || x > n || a <= 0.0 || b<= 0.0) {
        throw IllegalArgumentException("betabinomLogPDF: parameters out of bound.")
    }

    let t = comb(n, x)
    let x_f = Float64(x)
    let n_f = Float64(n)
    let res = log(Float64(t)) + betaLog(x_f + a, n_f - x_f + b) - betaLog(a, b)
    return res
}


/*
 * Probability density function
 */
public func betabinomPDF(x: Int64, n: Int64, a: Float64, b: Float64): Float64 {
    if (n < 0 || x < 0 || x > n || a <= 0.0 || b<= 0.0) {
        throw IllegalArgumentException("betabinomPDF: parameters out of bound.")
    }

    let res = betabinomLogPDF(x, n, a, b)
    return exp(res)
}


/*
 * Cumulative probability density function
 */
public func betabinomCDF(x: Int64, n: Int64, a: Float64, b: Float64): Float64 {
    if (n < 0 || x < 0 || x > n || a <= 0.0 || b<= 0.0) {
        throw IllegalArgumentException("betabinomCDF: parameters out of bound.")
    }

    var res = 0.0
    for (i in 0..(x + 1)) {
        res += betabinomPDF(i, n, a, b)
    }
    return res 
}


/*
 * Log of cumulative probability density function
 */
public func betabinomLogCDF(x: Int64, n: Int64, a: Float64, b: Float64): Float64 {
    if (n < 0 || x < 0 || x > n || a <= 0.0 || b<= 0.0) {
        throw IllegalArgumentException("betabinomLogCDF: parameters out of bound.")
    }

    let res = betabinomCDF(x, n, a, b)
    if (res < 0.000001) {
        throw IllegalArgumentException("betabinomLogCDF: return-value too small.")
    }

    return log(res)
}

@Test
public class TestBetaBinom {
    @TestCase
    func testBetabinom(): Unit {
        @Assert(approxEqual(betabinomPDF(2, 5, 0.2, 0.8), 0.08064,  atol:1e-13))
        @Assert(approxEqual(betabinomCDF(2, 5, 0.2, 0.8),   0.821184, atol:1e-8))
    }
}
