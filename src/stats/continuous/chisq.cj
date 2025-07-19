package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

public func chdtr(df: Float64, x: Float64): Float64 {
    return igam(df / 2.0, x / 2.0)
}

public func chdtri(df: Float64, y: Float64): Float64 {
    return 2.0 * igami(0.5 * df, y)
}

/*
 * Probability density function for chi distribution
 */
public func chisqPDF(x: Float64, df: Float64): Float64 {
    let ans = pow(x, df / 2.0 - 1.0) * exp(-x / 2.0) / gamma(df / 2.0) / pow(2.0, df / 2.0)
    return ans
}

/*
 * Cumulative probability density function for chi distribution
 * 
 */
public func chisqCDF(x: Float64, df: Float64): Float64 {
    let ans: Float64 = unsafe { chdtr(df, x) }
    return ans
}


public func chisqPPF(p: Float64, df: Float64): Float64 {
    let ans: Float64 = unsafe { chdtri(df, 1.0 - p) }
    return ans
}


/*
 * Sampling from the chi distribution
 */
public func chisqSample(r: Random, df: Float64): Float64 {
    let x: Float64 = r.nextFloat64()
    return chisqPPF(x, df)
}

@Test
public class TestChisq {
    @TestCase
    func testChisq(): Unit {
        @Assert(approxEqual(chisqPDF(1.0, 2.0), 0.3032653298563167,  atol:1e-15))
        @Assert(approxEqual(chisqCDF(1.0, 2.0), 0.3934693402873665,  atol:1e-6))
        @Assert(approxEqual(chisqPPF(0.1, 2.0), 0.21072103131565276, atol:1e-6))
    }
}
