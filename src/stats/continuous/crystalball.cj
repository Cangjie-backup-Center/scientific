package scientific.stats.continuous

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.stats.normal.*
import scientific.stats.random.*

/*
 * Log of Probability density function
 */
public func crystalballLogPDF(x: Float64, beta: Float64, m: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (beta <= 0.0 || m <= 1.0) {
        throw IllegalArgumentException("crystalballLogPDF: shape parameter out of bound.")
    } 

    let N = 1.0 / (m / beta / (m - 1.0) * exp(- 0.5 * beta * beta) + sqrt(2.0 * Float64.getPI()) * normalCDF(beta))
    var res = log(N)

    if (y > -beta) {
        res -= 0.5 * y * y 
    } else {
        let B = m / abs(beta) - abs(beta)
        res += m * log(m) - 0.5 * beta * beta - m * log(abs(beta)) - m * log(B - y)
    }

    return res - log(scale)
}

/*
 * Probability density function
 */
public func crystalballPDF(x: Float64, beta: Float64, m: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (beta <= 0.0 || m <= 1.0) {
        throw IllegalArgumentException("crystalballPDF: shape parameter out of bound.")
    } 

    return exp(crystalballLogPDF(x, beta, m, loc: loc, scale: scale))
}

/*
 * Cumulative probability density function
 */
public func crystalballCDF(x: Float64, beta: Float64, m: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (beta <= 0.0 || m <= 1.0) {
        throw IllegalArgumentException("crystalballCDF: shape parameter out of bound.")
    } 
    
    let N = 1.0 / (m / beta / (m - 1.0) * exp(- 0.5 * beta * beta) + sqrt(2.0 * Float64.getPI()) * normalCDF(beta))
    var res = N

    if (y > -beta) {
        res *= ((m / beta) * exp(- beta * beta * 0.5) / (m - 1.0) + sqrt(2.0 * Float64.getPI()) * (normalCDF(y) - normalCDF(-beta)))
    } else {
        let temp = m / beta
        res *= (pow(temp , m) * exp(- beta * beta * 0.5) * pow(temp - beta - y, - m + 1.0) / (m - 1.0))
    }

    return res
}

/*
 * Log of Cumulative probability density function
 */
public func crystalballLogCDF(x: Float64, beta: Float64, m: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 {
    let y = (x - loc) / scale

    if (beta <= 0.0 || m <= 1.0) {
        throw IllegalArgumentException("crystalballLogCDF: shape parameter out of bound.")
    } 

    let temp = crystalballCDF(x, beta, m, loc: loc, scale: scale)

    if (temp < 0.000001) {
        throw IllegalArgumentException("crystalballLogCDF: return-value too small.")
    }

    return log(temp)
}


/*
 * ppf
 */
public func crystalballPPF(q: Float64, beta: Float64, m: Float64, loc!: Float64 = 0.0, scale!: Float64 = 1.0): Float64 { 
    if (q <= 0.0 || q >= 1.0) {
        throw IllegalArgumentException("crystalballPPF: quantile out of bound.")
    }

    if (beta <= 0.0 || m <= 1.0) {
        throw IllegalArgumentException("crystalballPPF: shape parameter out of bound.")
    } 
    let temp = - 0.5 * beta * beta
    var N = 1.0 / (m / beta / (m - 1.0) * exp(temp) + sqrt(2.0 * Float64.getPI()) * normalCDF(beta))
    let pbeta = N *  (m / beta) * exp(temp) / (m - 1.0)

    var res = 0.0
    let eb2 = exp(temp)
    let C = (m / beta) * eb2 / (m - 1.0)
    N = 1.0 / (C + sqrt(2.0 * Float64.getPI()) * normalCDF(beta))

    if (q < pbeta) {
        let t = (m - 1.0) * pow(m / beta, -m)/ eb2 * q / N
        res = m / beta - beta - pow(t, 1.0/(1.0 - m))
    } else {
        res = normalPPF(normalCDF(-beta) + (1.0 / sqrt(2.0 * Float64.getPI())) * (q / N - C))
    }

    return res * scale + loc
}

@Test
public class TestCrystalball {
    @TestCase
    func testCrystalball(): Unit {
        @Assert(approxEqual(crystalballLogPDF(1.0, 2.0, 3.0, loc: 2.0, scale: 3.0), -2.0906938992051, atol:1e-13))
        @Assert(approxEqual(crystalballLogCDF(1.0, 2.0, 3.0, loc: 2.0, scale: 3.0), -0.9664416498876, atol:1e-13)) 
        @Assert(approxEqual(crystalballPPF(0.2, 2.0, 3.0, loc: 2.0, scale: 3.0),    -0.6803790611051, atol:1e-6))
    }
}
