package stats.stattest

import linear.randn
import stats.summary.mean
import stats.summary.sampleVariance

/* Tests based on Student's t distribution */

func ttest_1samp<T>(a: Vector<T>, popmean: T, alternative!:String = "two-sided"): (Float64, Float64)
    where T <: Float<T> {
    let n = a.size()
    let df = n - 1
    let d = mean(a) - popmean
    let v = sampleVariance(a)
    let t = (d / sqrt(v / T.fromInt(n))).toFloat64()
    let prob = ttest_finish(df, t, alternative)
    return (t, prob)
}

public func testTTest1Samp() {
    let a1 = vector<Float64>([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
    let (t1, prob1) = ttest_1samp(a1, 3.0)
    assertApproxEqual(t1,    0.654654, atol:1e-6)
    assertApproxEqual(prob1, 0.541605, atol:1e-6)
    let (t2, prob2) = ttest_1samp(a1, 3.0, alternative:"less")
    assertApproxEqual(t2,    0.654654, atol:1e-6)
    assertApproxEqual(prob2, 0.729198, atol:1e-6)
    let (t3, prob3) = ttest_1samp(a1, 3.0, alternative:"greater")
    assertApproxEqual(t3,    0.654654, atol:1e-6)
    assertApproxEqual(prob3, 0.270802, atol:1e-6)
}

public func testTTest1Samp2() {
    let r = Random(0)
    let a = randn(r, 100, 2.5, 4.0)
    let (t1, prob1) = ttest_1samp(a, 2.5)
    assertApproxEqual(t1,    -0.931961, atol:1e-6)
    assertApproxEqual(prob1,  0.353624, atol:1e-6)
    let (t2, prob2) = ttest_1samp(a, 3.0)
    assertApproxEqual(t2,    -2.179624, atol:1e-6)
    assertApproxEqual(prob2,  0.014160, atol:1e-6)
}

public func testTTest() {
    testTTest1Samp()
    testTTest1Samp2()
}
