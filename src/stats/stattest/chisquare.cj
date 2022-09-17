package stats.stattest

/* Power-divergence and chi-square test. */

from std import math.*
from std import unittest.*
from std import unittest.testmacro.*

import linear.Vector
import linear.vector
import linear.sum
import linear.power
import numbers.Float
import numbers.approxEqual
import numbers.assertApproxEqual
import stats.summary.mean
import stats.continuous.chisqCDF

/*
 * Cressie-Read power divergence statistic and goodness of fit.
 */
public func powerDivergence(
    f_obs: Vector<Float64>, f_exp:Vector<Float64>, ddof!:Int64 = 0,
    lambda!:Float64 = 1.0): (Float64, Float64) {

    let n = f_obs.size()
    if (n != f_exp.size()) {
        throw IllegalArgumentException("powerDivergence: size do not match")
    }

    var terms: Vector<Float64>
    if (lambda == 1.0) {
        // Pearson's chi-squared statistic
        terms = power(f_obs - f_exp, 2.0) / f_exp
    } else if (lambda == 0.0) {
        // Log-likelihood ratio (i.e. G-test)
        terms = vector<Float64>(n, {i => 2.0 * f_obs[i] * log(f_obs[i] / f_exp[i])})
    } else if (lambda == -1.0) {
        // Modified log-likelihood ratio
        terms = vector<Float64>(n, {i => 2.0 * f_exp[i] * log(f_exp[i] / f_obs[i])})
    } else {
        // General case
        terms = f_obs * (power(f_obs / f_exp, lambda) - 1.0)
        terms = terms / (0.5 * lambda * (lambda + 1.0))
    }

    let stat: Float64 = sum(terms)
    let prob = 1.0 - chisqCDF(stat, Float64(n - 1 - ddof))
    return (stat, prob)
}

/*
 * Power divergence statistic with named lambdas.
 */
public func powerDivergence(
    f_obs: Vector<Float64>, f_exp: Vector<Float64>, ddof!:Int64=0,
    method!:String="pearson"): (Float64, Float64) {

    var lambda: Float64
    if (method == "pearson") {
        lambda = 1.0
    } else if (method == "log-likelihood") {
        lambda = 0.0
    } else if (method == "freeman-tukey") {
        lambda = -0.5
    } else if (method == "mod-log-likelihood") {
        lambda = -1.0
    } else if (method == "neyman") {
        lambda = -2.0
    } else if (method == "cressie-read") {
        lambda = 2.0 / 3.0
    } else {
        throw IllegalArgumentException("powerDivergence: unknown method")
    }
    return powerDivergence(f_obs, f_exp, ddof:ddof, lambda:lambda)
}

public func powerDivergence(
    f_obs: Vector<Float64>, ddof!:Int64 = 0, lambda!:Float64 = 1.0): (Float64, Float64) {
    let n = f_obs.size()
    let obs_mean = mean(f_obs)
    let f_exp = vector<Float64>(n, obs_mean)
    return powerDivergence(f_obs, f_exp, ddof:ddof, lambda:lambda)
}

public func powerDivergence(
    f_obs: Vector<Float64>, ddof!:Int64 = 0, method!:String = "pearson"): (Float64, Float64) {
    let n = f_obs.size()
    let obs_mean = mean(f_obs)
    let f_exp = vector<Float64>(n, obs_mean)
    return powerDivergence(f_obs, f_exp, ddof:ddof, method:method)
}

/*
 * Chi-squared test
 */
public func chisquare(
    f_obs: Vector<Float64>, f_exp: Vector<Float64>, ddof!:Int64 = 0): (Float64, Float64) {
    return powerDivergence(f_obs, f_exp, ddof:ddof, method:"pearson")
}

public func chisquare(
    f_obs: Vector<Float64>, ddof!:Int64 = 0): (Float64, Float64) {
    return powerDivergence(f_obs, ddof:ddof, method:"pearson")
}

@Test
public class TestChisquare {
    @TestCase
    func testChisquare1(): Unit {
        // Simple Chi-square test, expected frequency set to uniform.
        let (stat, prob) = chisquare(
            vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0])
        )
        @Assert(approxEqual(stat, 2.0, atol:1e-10))
        @Assert(approxEqual(prob, 0.84914503608460956, atol:1e-10))
    }

    @TestCase
    func testChisquare2(): Unit {
        // Test with both observed and expected frequencies.
        let (stat, prob) = chisquare(
            vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            vector<Float64>([16.0, 16.0, 16.0, 16.0, 16.0, 8.0])
        )
        @Assert(approxEqual(stat, 3.5, atol:1e-10))
        @Assert(approxEqual(prob, 0.62338762774958223, atol:1e-10))
    }

    @TestCase
    func testChisquare3(): Unit {
        // Test with custom degree of freedom
        let (stat, prob) = chisquare(
            vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]), ddof:1
        )
        @Assert(approxEqual(stat, 2.0, atol:1e-10))
        @Assert(approxEqual(prob, 0.73575888234288467, atol:1e-10))
    }

    @TestCase
    func testPowerDivergence1(): Unit {
        // Test log-likelihood with expected frequency set to uniform.
        let (stat, prob) = powerDivergence(
            vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            method:"log-likelihood"
        )
        @Assert(approxEqual(stat, 2.006573162632538, atol:1e-10))
        @Assert(approxEqual(prob, 0.84823476779463769, atol:1e-10))
    }

    @TestCase
    func testPowerDivergence2(): Unit {
        // Test log-likelihood with expected frequencies.
        let (stat, prob) = powerDivergence(
            vector<Float64>([16.0, 18.0, 16.0, 14.0, 12.0, 12.0]),
            vector<Float64>([16.0, 16.0, 16.0, 16.0, 16.0, 8.0]),
            method:"log-likelihood"
        )
        @Assert(approxEqual(stat, 3.3281031458963746, atol:1e-10))
        @Assert(approxEqual(prob, 0.6495419288047497, atol:1e-10))
    }
}
