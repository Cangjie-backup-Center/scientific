package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

foreign func igam(a: Float64, x: Float64): Float64
foreign func igami(a: Float64, p: Float64): Float64
foreign func lgam(x: Float64): Float64

/*
 * Use lgam to evaluate gamma for now.
 * Cephes's gamma returns strange results
 */
public func gamma(x: Float64): Float64 {
    return exp(gammaLog(x))
}

/*
 * log gamma value
 */
public func gammaLog(x: Float64): Float64 {
    let ans: Float64 = unsafe { lgam(x) }
    return ans
} 

/*
 * log multigamma value
 */
public func multiGammaLog(rval: Float64, dim: Int64): Float64 {
    let d = Float64(dim)
    let res1 = d * (d - 1.0) / 4.0 * log(Float64.PI) 
    var res2 = 0.0
    for (i in 0..dim) {
        res2 += gammaLog(rval - Float64(i) / 2.0)
    }
    return res1 + res2
}

/*
 * Probability density function for gamma distribution
 */
public func gammaPDF(x: Float64, alpha: Float64): Float64 {
    let ans: Float64 = pow(x, alpha - 1.0) * exp(-x) / gamma(alpha)
    return ans
}

/*
 * Cumulative probability density function for chi distribution
 */
public func gammaCDF(x: Float64, alpha: Float64): Float64 {
    let ans: Float64 = unsafe { igam(alpha, x) }
    return ans
}


public func gammaPPF(pp: Float64, alpha: Float64): Float64 {
    let ans: Float64 = unsafe { igami(alpha, 1.0 - pp) }
    return ans
}


/*
 * Sampling from the gamma distribution
 */
public func gamSample(r: Random, alpha: Float64): Float64 {
    let x: Float64 = r.nextFloat64()
    return gammaPPF(x, alpha)
}

@Test
public class TestGamma {
    @TestCase
    func testGammaPDF(): Unit {
        @Assert(approxEqual(gammaPDF(1.0, 4.0), 0.06131324019524039,  atol:1e-13))
        @Assert(approxEqual(gammaPDF(3.0, 4.0), 0.22404180765538775,  atol:1e-13))
        @Assert(approxEqual(gammaPDF(5.0, 4.0), 0.1403738958142805,   atol:1e-13))
        @Assert(approxEqual(gammaPDF(7.0, 4.0), 0.052129252364199824, atol:1e-13))
        @Assert(approxEqual(gammaPDF(9.0, 4.0), 0.014994291196531574, atol:1e-13))
    }

    @TestCase
    func testGammaCDF(): Unit {
        @Assert(approxEqual(gammaCDF(1.0, 4.0), 0.01898815687615381,  atol:1e-13))
        @Assert(approxEqual(gammaCDF(3.0, 4.0), 0.35276811121776874,  atol:1e-13))
        @Assert(approxEqual(gammaCDF(5.0, 4.0), 0.7349740847026385,   atol:1e-13))
        @Assert(approxEqual(gammaCDF(7.0, 4.0), 0.9182345837552784,   atol:1e-13))
        @Assert(approxEqual(gammaCDF(9.0, 4.0), 0.9787735136970911,   atol:1e-13))
    }

    @TestCase
    func testGammaPPF(): Unit {
        @Assert(approxEqual(gammaPPF(0.1, 4.0), 1.7447695628249114,   atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.3, 4.0), 2.7637110426126483,   atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.5, 4.0), 3.672060748850897,    atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.7, 4.0), 4.762229096535917,    atol:1e-13))
        @Assert(approxEqual(gammaPPF(0.9, 4.0), 6.680783068255865,    atol:1e-13))
    }

    @TestCase
    func testMultiGammaLog(): Unit {
        @Assert(approxEqual(multiGammaLog(23.5, 10), 457.1766747829046,    atol:1e-6))
        @Assert(approxEqual(multiGammaLog(10.0, 10), 107.44809807262865,   atol:1e-6))
        @Assert(approxEqual(multiGammaLog(5.0,  10), 35.81035866069934,    atol:1e-6))
    }
}
