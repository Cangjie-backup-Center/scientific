package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Probability density function for laplace distribution
 */
public func laplacePDF(x: Float64, lambda: Float64, mu: Float64): Float64 {
    return 1.0 / (2.0 * lambda) * pow(Float64.getE(), -abs(x - mu) / lambda)
}


/*
 * Cumulative density function for laplace distribution
 */
public func laplaceCDF(x: Float64, lambda: Float64, mu: Float64): Float64{
    if (x < mu) {
        return 0.5 * exp((x - mu) / lambda)
    } else {
        return 1.0 - 0.5 * exp((mu - x) / lambda )
    }
}

/*
 * Sampling from the laplace distribution
 */
public func laplaceSample(m: Random, lambda: Float64, mu: Float64): Float64{
    var u1 = m.nextFloat64()
    var u2 = m.nextFloat64()
    var x: Float64 = 0.0
    if (u1 <= 0.5) {
        x = -lambda * log(1.0 - u2)
    } else {
        x = lambda * log(u2)
    }
    return x + mu
}

@Test
public class TestLaplace {
    @TestCase
    func testLaplacePDF(): Unit {
        @Assert(approxEqual(laplacePDF(-2.0, 1.0, 0.0), 0.06766764161830635, atol:1e-13))
        @Assert(approxEqual(laplacePDF(-1.0, 1.0, 0.0), 0.18393972058572117, atol:1e-13))
        @Assert(approxEqual(laplacePDF(0.0, 1.0, 0.0),  0.5,                 atol:1e-13))
        @Assert(approxEqual(laplacePDF(1.0, 1.0, 0.0),  0.18393972058572117, atol:1e-13))
        @Assert(approxEqual(laplacePDF(2.0, 1.0, 0.0),  0.06766764161830635, atol:1e-13))
    }

    @TestCase
    func testLaplaceCDF(): Unit {
        @Assert(approxEqual(laplaceCDF(-2.0, 1.0, 0.0), 0.06766764161830635, atol:1e-13))
        @Assert(approxEqual(laplaceCDF(-1.0, 1.0, 0.0), 0.18393972058572117, atol:1e-13))
        @Assert(approxEqual(laplaceCDF(0.0, 1.0, 0.0),  0.5,                 atol:1e-13))
        @Assert(approxEqual(laplaceCDF(1.0, 1.0, 0.0),  0.8160602794142788,  atol:1e-13))
        @Assert(approxEqual(laplaceCDF(2.0, 1.0, 0.0),  0.9323323583816936,  atol:1e-13))
    }
}
