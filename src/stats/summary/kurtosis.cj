package scientific.stats.summary

import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*

public func kurtosis<T>(a: Vector<T>): T where T <: Float<T> {
    let len = a.size()
    let m = mean(a)
    let v = variance(a)

    var diff: T
    var diffsq: T
    var s = T.fromInt(0)
    for (i in 0..len) {
        diff = a[i] - m
        diffsq = diff * diff
        s = s + diffsq * diffsq
    }

    return (s / T.fromInt(len)) / (v * v) - T.fromInt(3)
}

@Test
public class TestKurtosis {
    // Python's pandas and stats compute skewness and kurtosis differently.
    // We use the version in stats.
    @TestCase
    func testKurtosis(): Unit {
        var a1 = vector<Float64>(10, { i => Float64(i) })
        @Assert(approxEqual(kurtosis(a1), -1.2242424242424244, atol:1e-13))
    }
}
