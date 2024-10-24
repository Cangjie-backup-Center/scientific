package scientific.stats.summary

import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*

public func skew<T>(a: Vector<T>, bias!: Bool = true): T where T <: Float<T> {
    let len = a.size()
    let m = mean(a)
    let v = variance(a)
    var s = T.fromInt(0)
    var diff: T
    for(i in 0..len) {
        diff = a[i] - m
        s = s + diff * diff * diff
    }
    let n = T.fromInt(len)

    var res = s / n / power(v, T.fromFloat(1.5)) 

    /* If bias == false, then the calculations are corrected for statistical bias. */
    if(bias == false) {
        res *= sqrt(n * (n - T.fromFloat(1.0))) / (n - T.fromFloat(2.0))
    }  

    return res
}

@Test
public class TestSkew {
    @TestCase
    func testSkew(): Unit {
        var a1 = vector<Float64>(10, { i => Float64(i) })
        @Assert(approxEqual(skew(a1), 0.0, atol:1e-13))
    }
}
