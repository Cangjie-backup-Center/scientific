package scientific.stats.stattest

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.random.*
import scientific.stats.normal.randn
import scientific.stats.summary.*

/* Tests based on Student's t distribution */

public func ttest1Samp<T>(a: Vector<T>, popmean: T, alternative!:String = "two-sided"): (Float64, Float64)
    where T <: Float<T> {
    let n = a.size()
    let df = n - 1
    let d = mean(a) - popmean
    let v = variance(a, ddof:1)
    let t = (d / sqrt(v / T.fromInt(n))).toFloat64()
    let prob = ttest_finish(df, t, alternative)
    return (t, prob)
}

func equal_var_ttest_denom(v1: Float64, n1: Float64, v2: Float64, n2: Float64): (Float64, Float64) {
    let df = n1 + n2 - 2.0
    let svar = ((n1 - 1.0) * v1 + (n2 - 1.0) * v2) / df
    let denom = sqrt(svar * (1.0 / n1 + 1.0 / n2))
    return (df, denom)
}

func unequal_var_ttest_denom(v1: Float64, n1: Float64, v2: Float64, n2: Float64): (Float64, Float64) {
    let vn1 = v1 / n1
    let vn2 = v2 / n2
    let df = pow(vn1 + vn2, 2.0) / (pow(vn1, 2.0) / (n1 - 1.0) + pow(vn2, 2.0) / (n2 - 1.0))
    let denom = sqrt(vn1 + vn2)
    return (df, denom)
}

public func ttestIndFromStats(
    mean1: Float64, std1: Float64, nobs1: Int64, mean2: Float64, std2: Float64, nobs2: Int64,
    equal_var!:Bool = true, alternative!:String = "two-sided") {
    var res: (Float64, Float64)
    if (equal_var) {
        res = equal_var_ttest_denom(
            pow(std1, 2.0), Float64(nobs1), pow(std2, 2.0), Float64(nobs2))
    } else {
        res = unequal_var_ttest_denom(
            pow(std1, 2.0), Float64(nobs1), pow(std2, 2.0), Float64(nobs2))
    }
    let (df, denom) = res
    let t = (mean1 - mean2) / denom
    let prob = ttest_finish(Int64(df), t, alternative)
    return (t, prob)
}

public func ttestInd<T>(a: Vector<T>, b: Vector<T>, equal_var!:Bool = true,
                         alternative!:String = "two-sided"): (Float64, Float64)
                        where T <: Float<T> {
    let v1 = variance(a, ddof:1)
    let v2 = variance(b, ddof:1)
    let m1 = mean(a)
    let m2 = mean(b)
    var res: (Float64, Float64)
    if (equal_var) {
        res = equal_var_ttest_denom(
            v1.toFloat64(), Float64(a.size()), v2.toFloat64(), Float64(b.size()))
    } else {
        res = unequal_var_ttest_denom(
            v1.toFloat64(), Float64(a.size()), v2.toFloat64(), Float64(b.size()))
    }
    let (df, denom) = res
    let t = (m1 - m2).toFloat64() / denom
    let prob = ttest_finish(Int64(df), t, alternative)
    return (t, prob)
}

public func ttestRel<T>(a: Vector<T>, b: Vector<T>, alternative!:String = "two-sided"): (Float64, Float64)
                        where T <: Float<T> {
    if (a.size() != b.size()) {
        throw IllegalArgumentException("ttestRel: dimension mismatch")
    }
    let n = a.size()
    let df = n - 1
    let d = a - b
    let v = variance(d, ddof:1)
    let dm = mean(d)
    let t = (dm / sqrt(v / T.fromInt(n))).toFloat64()
    let prob = ttest_finish(df, t, alternative)
    return (t, prob)
}

@Test
public class TestTTest {
    @TestCase
    func testTTest1Samp(): Unit {
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
        let (t1, prob1) = ttest1Samp(a1, 3.0)
        @Assert(approxEqual(t1,    0.654654, atol:1e-6))
        @Assert(approxEqual(prob1, 0.541605, atol:1e-6))
        let (t2, prob2) = ttest1Samp(a1, 3.0, alternative:"less")
        @Assert(approxEqual(t2,    0.654654, atol:1e-6))
        @Assert(approxEqual(prob2, 0.729198, atol:1e-6))
        let (t3, prob3) = ttest1Samp(a1, 3.0, alternative:"greater")
        @Assert(approxEqual(t3,    0.654654, atol:1e-6))
        @Assert(approxEqual(prob3, 0.270802, atol:1e-6))
    }

    @TestCase
    func testTTest1Samp2(): Unit {
        let r = Random(0)
        let a = randn(r, 100, 2.5, 4.0)
        let (t1, prob1) = ttest1Samp(a, 2.5)
        @Assert(approxEqual(t1,    -0.931961, atol:1e-6))
        @Assert(approxEqual(prob1,  0.353624, atol:1e-6))
        let (t2, prob2) = ttest1Samp(a, 3.0)
        @Assert(approxEqual(t2,    -2.179624, atol:1e-6))
        @Assert(approxEqual(prob2,  0.031656, atol:1e-6))
    }

    @TestCase
    func testTTestIndFromStats(): Unit {
        // TODO: the value of prob2 is off, since we have rounded down df.
        let (t1, prob1) = ttestIndFromStats(15.0, sqrt(87.5), 13, 12.0, sqrt(39.0), 11)
        @Assert(approxEqual(t1,    0.905136, atol:1e-6))
        @Assert(approxEqual(prob1, 0.375200, atol:1e-6))
        let (t2, prob2) = ttestIndFromStats(15.0, sqrt(87.5), 13, 12.0, sqrt(39.0), 11, equal_var:false)
        @Assert(approxEqual(t2,    0.935846, atol:1e-6))
        @Assert(approxEqual(prob2, 0.360516, atol:1e-6))
    }

    @TestCase
    func testTTestInd(): Unit {
        // TODO: the value of prob2 is off, since we have rounded down df.
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
        let a2 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0])
        let (t1, prob1) = ttestInd(a1, a2)
        @Assert(approxEqual(t1,    -0.831551, atol:1e-6))
        @Assert(approxEqual(prob1,  0.421901, atol:1e-6))
        let (t2, prob2) = ttestInd(a1, a2, equal_var:false)
        @Assert(approxEqual(t2,    -0.866025, atol:1e-6))
        @Assert(approxEqual(prob2,  0.404970, atol:1e-6))
    }

    @TestCase
    func testTTestRel(): Unit {
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
        let a2 = vector([2.0, 2.0, 4.0, 4.0, 6.0, 6.0])
        let (t1, prob1) = ttestRel(a1, a2)
        @Assert(approxEqual(t1,    -2.236068, atol:1e-6))
        @Assert(approxEqual(prob1,  0.075587, atol:1e-6))
    }
}
