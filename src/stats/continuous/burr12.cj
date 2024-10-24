package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func burr12LogPDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burr12LogPDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burr12LogPDF: shape parameter out of bound.")
    }

    return log(c) + log(d) + (c - 1.0) * log(y) - (d + 1.0) * log(1.0 + pow(y, c)) - log(scale)

}

/*
 * Probability density function
 */
public func burr12PDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burr12PDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burr12PDF: shape parameter out of bound.")
    }

    return exp(burr12LogPDF(x, c, d, loc: loc, scale: scale))

}

/*
 * Cumulative probability density function
 */
public func burr12CDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burr12CDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burr12CDF: shape parameter out of bound.")
    }
    
    let temp = 1.0 + pow(y, c)
    return 1.0 - pow(temp, -d)
}

/*
 * Log of Cumulative probability density function
 */
public func burr12LogCDF(x: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    let y = (x - loc) / scale

    if(y < 0.0) {
        throw IllegalArgumentException("burr12LogCDF: input value x out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burr12LogCDF: shape parameter out of bound.")
    }

    let temp = burr12CDF(x, c, d, loc: loc, scale: scale)

    if(temp < 0.000001) {
        throw IllegalArgumentException("burr12CDF: return-value too small.")
    }
    return log(temp)
}


/*
 * ppf
 */
public func burr12PPF(q: Float64, c: Float64, d: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {

    if(q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("burr12PPF: quantile out of bound.")
    }

    if(c <= 0.0 || d <= 0.0) {
        throw IllegalArgumentException("burr12PPF: shape parameter out of bound.")
    }

    let temp = - 1.0 / d * log(1.0 - q)

    return pow(exp(temp) - 1.0, 1.0 / c) * scale + loc
}

@Test
public class TestBurr12 {
    @TestCase
    func testBurr12(): Unit {
        @Assert(approxEqual(burr12LogPDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -0.4871090971486748, atol:1e-13))
        @Assert(approxEqual(burr12LogCDF(2.0, 2.0, 3.0, loc: 1.0, scale: 2.0), -0.7174398731289899, atol:1e-13))
        @Assert(approxEqual(burr12PPF(0.2, 2.0, 3.0, loc: 1.0, scale: 2.0),     1.5557601821503295, atol:1e-13))
    }
}
