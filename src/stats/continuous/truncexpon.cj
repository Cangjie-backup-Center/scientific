package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func truncexponLogPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("truncexponLogPDF: input value out of bound.")
    }

    let res = -y - log(1.0 - exp(-k))
    return res - log(scale)
}

/*
 * Probability density function
 */
public func truncexponPDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("truncexponPDF: input value out of bound.")
    }

    return exp(truncexponLogPDF(x, k, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func truncexponCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("truncexponPDF: input value out of bound.")
    }

    let res = (exp(-y) - 1.0) / (exp(-k) - 1.0)
    return res
}

/*
 * Log of Cumulative probability density function
 */
public func truncexponLogCDF(x: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale
    if (y < 0.0 || y > k) {
        throw IllegalArgumentException("truncexponLogCDF: input value out of bound.")
    }

    let temp = truncexponCDF(x, k, loc:loc, scale: scale)
    if (temp < 0.000001) {
        throw IllegalArgumentException("truncexponLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * PPF
 */
public func truncexponPPF(q: Float64, k: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("truncexponPPF: quantile out of bound.")
    }

    let res = -log(1.0 + q * (exp(-k) - 1.0))
    return res * scale + loc
}

@Test
public class TestTruncExpon {
    @TestCase
    func testTruncexpon(): Unit {
        @Assert(approxEqual(truncexponLogPDF(2.0, 2.0, loc: 1.0, scale: 2.0), -1.0477337226910861, atol:1e-13))
        @Assert(approxEqual(truncexponLogCDF(2.0, 2.0, loc: 1.0, scale: 2.0), -0.7873386716983295, atol:1e-13))
        @Assert(approxEqual(truncexponPPF(0.2, 2.0, loc: 1.0, scale: 2.0),     1.3797390060575163, atol:1e-6))
    }
}
