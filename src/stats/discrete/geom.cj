package scientific.stats.discrete

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Probability density function for geom distribution
 */
public func geomPDF(p: Float64, x: Int64): Float64 {
    return pow(1.0 - p, Float64(x - 1)) * p
}

/*
 * Cumulative density function for geom distribution
 */
public func geomCDF(p: Float64, x: Int64) : Float64 {
    var ans: Float64 = 0.0
    for (i in 1..(x + 1)) {
        ans += geomPDF(p, i)
    }
    return ans
}

/*
 * Sampling from the geom distribution
 */
public func geomSample(m: Random, p: Float64): Int64 {
    var ans = 0
    var u:Float64 = 0.0
    do {
        u = m.nextFloat64()
        ans++
    } while (u > p)

    return ans
}

@Test
public class TestGeom {
    @TestCase
    func testGeomPDF(): Unit {
        @Assert(approxEqual(geomPDF(0.2, 1),  0.2,      atol:1e-6))
        @Assert(approxEqual(geomPDF(0.2, 5),  0.081920, atol:1e-6))
        @Assert(approxEqual(geomPDF(0.2, 7),  0.052429, atol:1e-6))
        @Assert(approxEqual(geomPDF(0.2, 10), 0.026844, atol:1e-6))
        @Assert(approxEqual(geomPDF(0.2, 15), 0.008796, atol:1e-6))
    }

    @TestCase
    func testGeomCDF(): Unit {
        @Assert(approxEqual(geomCDF(0.2, 1), 0.2,         atol:1e-13))
        @Assert(approxEqual(geomCDF(0.2, 3), 0.488,       atol:1e-13))
        @Assert(approxEqual(geomCDF(0.2, 5), 0.67232,     atol:1e-13))
        @Assert(approxEqual(geomCDF(0.2, 7), 0.7902848,   atol:1e-13))
        @Assert(approxEqual(geomCDF(0.2, 9), 0.865782272, atol:1e-13))
    }
}
