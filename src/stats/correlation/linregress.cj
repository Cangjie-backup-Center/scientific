package scientific.stats.correlation

import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.random.*
import scientific.stats.summary.*
import scientific.stats.stattest.ttest_finish

public struct LinregressResult <: ToString {
    public let slope: Float64
    public let intercept: Float64
    public let rvalue: Float64
    public let pvalue: Float64
    public let stderr: Float64
    public let intercept_stderr: Float64

    public init(slope: Float64, intercept: Float64, rvalue: Float64, pvalue: Float64,
                stderr: Float64, intercept_stderr: Float64) {
        this.slope = slope
        this.intercept = intercept
        this.rvalue = rvalue
        this.pvalue = pvalue
        this.stderr = stderr
        this.intercept_stderr = intercept_stderr
    }

    public func toString(): String {
        let builder = StringBuilder()
        builder.append("slope = ${slope}\n")
        builder.append("intercept = ${intercept}\n")
        builder.append("rvalue = ${rvalue}\n")
        builder.append("pvalue = ${pvalue}\n")
        builder.append("stderr = ${stderr}\n")
        builder.append("intercept_stderr = ${intercept_stderr}")
        return builder.toString()
    }
}

public func linregress(x: Vector<Float64>, y: Vector<Float64>,
                       alternative!:String = "two-sided"): LinregressResult {
    if (x.size() != y.size()) {
        throw IllegalArgumentException("linregress: input vectors must have the same size")
    }

    let n = x.size()
    let xmean = mean(x)
    let ymean = mean(y)
    let ssxm = variance(x)
    let ssym = variance(y)
    var ssxym: Float64 = 0.0
    for (i in 0..n) {
        ssxym += (x[i] - xmean) * (y[i] - ymean)
    }
    ssxym /= Float64(n)

    let slope = ssxym / ssxm
    let intercept = ymean - slope * xmean
    let rvalue = ssxym / sqrt(ssxm * ssym)
    let df = n - 2  // 2 degrees are used to estimate mean and std
    let t = rvalue * sqrt(Float64(df) / (1.0 - rvalue * rvalue))
    let pvalue = ttest_finish(df, t, alternative)
    let stderr = sqrt((1.0 - rvalue * rvalue) * ssym / ssxm / Float64(df))
    let intercept_stderr = stderr * sqrt(ssxm + xmean * xmean)
    return LinregressResult(slope, intercept, rvalue, pvalue, stderr, intercept_stderr)
}

@Test
public class TestLinregress {
    @TestCase
    func testLinregress1(): Unit {
        let m: Random = Random(2)
        let x = empty<Float64>(10)
        for (i in 0..10) {
            x[i] = m.nextFloat64()
        }
        let y = empty<Float64>(10)
        for (i in 0..10) {
            y[i] = 1.6 * x[i] + m.nextFloat64()
        }
        let result = linregress(x, y)
        @Assert(approxEqual(result.slope, 1.0966227, atol:1e-6))
        @Assert(approxEqual(result.intercept, 0.684875, atol:1e-6))
        @Assert(approxEqual(result.rvalue, 0.565231, atol:1e-6))
        @Assert(approxEqual(result.pvalue, 0.088620, atol:1e-6))
        @Assert(approxEqual(result.stderr, 0.565855, atol:1e-6))
        @Assert(approxEqual(result.intercept_stderr, 0.223107, atol:1e-6))
    }
}