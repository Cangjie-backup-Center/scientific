package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func burrLogPDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burrLogPDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burrLogPDF: shape parameter out of bound.")
    }

    return log(c) + log(d) - (c + 1.0) * log(y) - (d + 1.0) * log(1.0 + pow(y, -c)) - log(scale)

}

/*
 * Probability density function
 */
public func burrPDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burrPDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burrPDF: shape parameter out of bound.")
    }

    return exp(burrLogPDF(x, c, d, loc: loc, scale: scale))

}

/*
 * Cumulative probability density function
 */
public func burrCDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burrCDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burrCDF: shape parameter out of bound.")
    }

    let temp = 1.0 + pow(y, -c)
    return pow(temp, -d) 
}

/*
 * Log of Cumulative probability density function
 */
public func burrLogCDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burrLogCDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burrLogCDF: shape parameter out of bound.")
    }

    let temp = burrCDF(x, c, d, loc: loc, scale: scale)

    if(temp < 0.000001) {
        throw IllegalArgumentException("burrCDF: return-value too small.")
    }
    return log(temp)
}


/*
 * ppf
 */
public func burrPPF(q: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    if(q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("burrPPF: quantile out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burrPPF: shape parameter out of bound.")
    }

    let temp = pow(q, (-1.0 / d)) - 1.0

    return pow(temp, -1.0 / c) * scale + loc
}

@Test
public class TestBurr {
    @TestCase
    func testBurr(): Unit {
        @Assert(approxEqual(burrLogPDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -3.259697819388456,  atol:1e-13))
        @Assert(approxEqual(burrLogCDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -4.828313737302301,  atol:1e-13)) 
        @Assert(approxEqual(burrPPF(0.2, 2.0, 3.0, loc: 1.0, scale: 2.0),     3.3736035231035455, atol:1e-13)) 
    }
}
