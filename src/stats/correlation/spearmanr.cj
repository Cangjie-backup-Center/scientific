package scientific.stats.correlation

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.random.*
import scientific.stats.stattest.rankdata
import scientific.stats.stattest.ttest_finish
import scientific.stats.summary.*

public func spearmanr<T>(x: Vector<T>, y: Vector<T>, alternative!:String = "two-sided"): (Float64, Float64)
                        where T <: Real<T> & Comparable<T> & Hashable {
    if (x.size() != y.size()) {
        throw IllegalArgumentException("spearmanr: two input vectors should have same size")
    }
    let n = x.size()
    let rankedx = rankdata(x)
    let rankedy = rankdata(y)

    var Rsum: Float64 = 0.0
    var Ssum: Float64 = 0.0
    for (i in 0..n) {
        Rsum += rankedx[i]
        Ssum += rankedy[i]
    }
    let Ravg = Rsum / Float64(n)
    let Savg = Ssum / Float64(n)
    var cov: Float64 = 0.0
    var Rvar: Float64 = 0.0
    var Svar: Float64 = 0.0
    for (i in 0..n) {
        cov += (rankedx[i] - Ravg) * (rankedy[i] - Savg)
        Rvar += pow(rankedx[i] - Ravg, 2.0)
        Svar += pow(rankedy[i] - Savg, 2.0)
    }
    let rs = cov / sqrt(Rvar) / sqrt(Svar)
    let t = rs * sqrt((Float64(n) - 2.0) / (1.0 - pow(rs, 2.0)))
    let prob = ttest_finish(n - 2, t, alternative)
    return (rs, prob)
}

@Test
public class TestSpearmanR {
    @TestCase
    func testSpearmanR(): Unit {
        let x = vector([1, 2, 3, 6, 7])
        let y = vector([8, 9, 10, 4, 5])
        let (rs, prob) = spearmanr(x, y)
        @Assert(approxEqual(rs, -0.5))
        @Assert(approxEqual(prob, 0.391002, atol:1e-6))
    }

    @TestCase
    func testSpearmanR2(): Unit {
        let x = vector([1, 2, 3, 4, 5])
        let y = vector([5, 6, 7, 8, 7])
        let (rs, prob) = spearmanr(x, y)
        @Assert(approxEqual(rs, 0.820783, atol:1e-6))
        @Assert(approxEqual(prob, 0.088587, atol:1e-6))
    }
}
