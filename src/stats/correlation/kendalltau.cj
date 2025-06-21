package scientific.stats.correlation

import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.random.*
import scientific.stats.stattest.norm_finish
import scientific.stats.summary.*

public func kendalltau<T>(x: Vector<T>, y: Vector<T>, alternative!:String = "two-sided"): (Float64, Float64)
                        where T <: Real<T> & Comparable<T> {
    if (x.size() != y.size()) {
        throw IllegalArgumentException("kendalltau: two input vectors should have same size")
    }

    let n = x.size()
    var concordant: Float64 = 0.0
    var discordant: Float64 = 0.0
    var extrax: Float64 = 0.0
    var extray: Float64 = 0.0
    for (i in 0..n) {
        for (j in i+1..n) {
            if ((x[i] < x[j] && y[i] < y[j]) ||
                (x[i] > x[j] && y[i] > y[j])) {
                concordant += 1.0
            } else if ((x[i] < x[j] && y[i] > y[j]) ||
                       (x[i] > x[j] && y[i] < y[j])) {
                discordant += 1.0
            } else if (x[i] == x[j]) {
                extray += 1.0
            } else if (y[i] == y[j]) {
                extrax += 1.0
            }
        }
    }
    let tau = (concordant - discordant) /
        sqrt(concordant + discordant + extray) /
        sqrt(concordant + discordant + extrax)
    let vartau = (4.0 * Float64(n) + 10.0) / 9.0 / Float64(n) / (Float64(n) - 1.0)
    let prob = norm_finish(tau / sqrt(vartau), alternative)
    return (tau, prob)
}

@Test
public class TestKendallTau {
    @TestCase
    func testKendallTau(): Unit {
        // Note: we do not correct for ties, so the results
        // are slightly different from that in scipy
        let x = vector([12, 2, 1, 12, 2])
        let y = vector([1, 4, 7, 1, 0])
        let (tau, prob) = kendalltau(x, y)
        @Assert(approxEqual(tau, -0.447214, atol:1e-6))  // scipy gives -0.471405
        @Assert(approxEqual(prob, 0.273322, atol:1e-6))  // scipy gives 0.282745
    }

    @TestCase
    func testKendallTau2(): Unit {
        let x = vector([1, 3, 5, 7, 9])
        let y = vector([6, 8, 2, 4, 10])
        let (tau, prob) = kendalltau(x, y)
        @Assert(approxEqual(tau, 0.2))
        @Assert(approxEqual(prob, 0.624206, atol:1e-6))
    }
}