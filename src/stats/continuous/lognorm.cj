package stats.continuous

import stats.utils.*
import stats.normal.*
from std import math.*

/*
 * Probability density function for log-normaml distribution
 */
public func lognormPDF(x: Float64, u: Float64, sigma: Float64): Float64 {
    if (x <= 0.0) {
        return 0.0
    } else {
        return 1.0 / (x * sqrt(2.0 * PI64) * sigma) * pow(E64, -pow((log(x) - u), 2.0) / (2.0 * pow(sigma, 2.0))) 
    }
}

public func lognormSample(m: Random, u:Float64, sigma: Float64): Float64{
    var y: Float64 = normalSampleFloat64(m, u, sigma)
    var x: Float64 = pow(E64, y)
    return x
}

@Test
public class TestLognorm {
    @TestCase
    func testLognorm(): Unit {
        @Assert(approxEqual(lognormPDF(1.0, 0.0, 0.5), 0.7978845608028654,    atol:1e-13))
        @Assert(approxEqual(lognormPDF(2.0, 0.0, 0.5), 0.15261382604754578,   atol:1e-13))
        @Assert(approxEqual(lognormPDF(3.0, 0.0, 0.5), 0.023794482261436562,  atol:1e-13))
        @Assert(approxEqual(lognormPDF(4.0, 0.0, 0.5), 0.004271843443527012,  atol:1e-13))
        @Assert(approxEqual(lognormPDF(5.0, 0.0, 0.5), 0.0008975784310716646, atol:1e-13)) 
    }
}
