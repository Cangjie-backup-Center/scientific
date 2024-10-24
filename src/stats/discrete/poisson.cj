package scientific.stats.discrete

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.utils.*
import scientific.stats.random.*

/*
 * Probability density function for poisson distribution
 */
public func poissonPDF(x: Int64, lambda: Float64): Float64 {
    return pow(lambda, Float64(x)) * exp(-lambda) / Float64(fac(x))
}

/*
 * Cumulative density function for poisson distribution
 */
public func poissonCDF(x: Int64, lambda: Float64) : Float64{
    var ans: Float64 = 0.0
    for (i in 0..(x + 1)) {
        ans += poissonPDF(i, lambda)
    }
    return ans
}


/*
 * Sampling from the poisson distribution
 */
public func poissonSample(m: Random, k: Float64): Int64{
    var a: Float64 = exp(-k)
    var b: Float64 = 1.0
    var u: Float64 = 0.0
    var x: Int64 = 0
    var i: Int64 = 0

    do {
        u = m.nextFloat64()
        b *= u
        i++
    } while (b >= a)

    x = i - 1
    return x
}

@Test
public class TestPoisson {
    @TestCase
    func testPoissonPDF(): Unit {
        @Assert(approxEqual(poissonPDF(1, 2.0), 0.270671, atol:1e-6))
        @Assert(approxEqual(poissonPDF(2, 2.0), 0.270671, atol:1e-6))
        @Assert(approxEqual(poissonPDF(3, 2.0), 0.180447, atol:1e-6))
        @Assert(approxEqual(poissonPDF(4, 2.0), 0.090224, atol:1e-6))
        @Assert(approxEqual(poissonPDF(5, 2.0), 0.036089, atol:1e-6))
    }

    @TestCase
    func testPoissonCDF(): Unit {
        @Assert(approxEqual(poissonCDF(1, 2.0), 0.40600584970983794, atol:1e-13))
        @Assert(approxEqual(poissonCDF(2, 2.0), 0.6766764161830634,  atol:1e-13))
        @Assert(approxEqual(poissonCDF(3, 2.0), 0.857123460498547,   atol:1e-13))
        @Assert(approxEqual(poissonCDF(4, 2.0), 0.9473469826562889,  atol:1e-13))
        @Assert(approxEqual(poissonCDF(5, 2.0), 0.9834363915193856,  atol:1e-13))
    }
}
