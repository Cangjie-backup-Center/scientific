package scientific.stats.summary

import std.math.*
import std.collection.HashMap
import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*
import scientific.stats.random.Random

public func mean<T>(a: Vector<T>): T where T <: Float<T> {
    let len = a.size()
    var sum = T.fromInt(0)
    for (i in 0..len) {
        sum = sum + a[i]
    }
    return sum / T.fromInt(len)
}

public func variance<T>(a: Vector<T>, ddof!:Int64 = 0): T where T <: Float<T> {
    let len = a.size()
    var avg = mean(a)
    var sum = T.fromInt(0)
    for (i in 0..len) {
        var diff = a[i] - avg
        sum = sum + diff * diff
    }
    return sum / T.fromInt(len - ddof)
}

public func std<T>(a: Vector<T>, ddof!:Int64 = 0): T where T <: Float<T> {
    return sqrt(variance(a, ddof:ddof))
}

public func covariance<T>(a: Vector<T>, b: Vector<T>, ddof!:Int64 = 0): T where T <: Float<T> {
    if (a.size() != b.size()) {
        throw IllegalArgumentException("covariance: input must be vectors of same size.")
    }

    let len = a.size()
    var sa = T.fromInt(0)
    var sb = T.fromInt(0)
    var sab = T.fromInt(0)
    for (i in 0..len) {
        sa = sa + a[i]
        sb = sb + b[i]
        sab = sab + a[i] * b[i]
    }

    var n = T.fromInt(len - ddof)
    return sab / n - (sa / n) * (sb / n)
}

public struct DescribeResult<T> <: ToString where T <: ToString {
    public let nobs: Int64
    public let min: T
    public let max: T
    public let mean: T
    public let variance: T
    public let skewness: T
    public let kurtosis: T

    public init(nobs: Int64, min: T, max: T, mean: T, variance: T, skewness: T, kurtosis: T) {
        this.nobs = nobs
        this.min = min
        this.max = max
        this.mean = mean
        this.variance = variance
        this.skewness = skewness
        this.kurtosis = kurtosis
    }

    public func toString(): String {
        let builder = StringBuilder()
        builder.append("nobs = ${nobs}")
        builder.append("min = ${min}")
        builder.append("max = ${max}")
        builder.append("mean = ${mean}")
        builder.append("variance = ${variance}")
        builder.append("skewness = ${skewness}")
        builder.append("kurtosis = ${kurtosis}")
        return builder.toString()
    }
}

public func describe<T>(a: Vector<T>): DescribeResult<T> where T <: Float<T> & Comparable<T> {
    return DescribeResult<T>(a.size(), min(a), max(a), mean(a), variance(a, ddof:1), skew(a), kurtosis(a))
}

public func mode<T>(a: Vector<T>): (T, Int64) where T <: CNumber<T> & Hashable {
    if (a.size() == 0) {
        throw IllegalArgumentException("mode: input is empty")
    }
    let repeat_count = HashMap<T, Int64>()
    let sz = a.size()
    for (i in 0..sz) {
        if (repeat_count.contains(a[i])) {
            repeat_count[a[i]] = repeat_count[a[i]] + 1
        } else {
            repeat_count[a[i]] = 1
        }
    }
    var max_val: T = T.fromInt(0)
    var max_count: Int64 = -1
    for ((k, v) in repeat_count) {
        if (v > max_count) {
            max_val = k
            max_count = v
        }
    }
    return (max_val, max_count)
}

public func gmean<T>(a: Vector<T>): T where T <: Float<T> {
    var res = T.fromInt(1)
    let n = a.size()
    for(i in 0..n){
        res *= a[i]
    }

    return power(res, T.fromInt(1) / T.fromInt(n))
}

public func gmean<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
    if (a.size() != b.size()) {
        throw IllegalArgumentException("gmean: data incompatible with weight.")
    }

    let n = a.size()
    var temp1 = T.fromInt(0)
    var temp2 = T.fromInt(0)
    for(i in 0..n) {
        temp1 += b[i] * log(a[i])
        temp2 += b[i]
    }
    return exp(temp1 / temp2)
}

public func hmean<T>(a: Vector<T>): T where T <: Float<T> {
    var res = T.fromInt(0)
    let n = a.size()
    for(i in 0..n){
        res += T.fromInt(1) / a[i]
    }

    return T.fromInt(n) / res
}

public func hmean<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
    if (a.size() != b.size()) {
        throw IllegalArgumentException("hmean: data incompatible with weight.")
    }

    let n = a.size()
    var temp1 = T.fromInt(0)
    var temp2 = T.fromInt(0)
    for(i in 0..n) {
        temp1 += b[i]
        temp2 += b[i] / a[i]
    }
    return temp1 / temp2
}

public func tmean<T>(a: Vector<T>): T where T <: Float<T> {
    return mean(a)
}

public func tmean<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> & Comparable<T> {
    if (limits.size != 2) {
        throw IllegalArgumentException("tmean: limits' size illegal.")
    }

    let lower = limits[0]
    let upper = limits[1]
    if(lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    var res = T.fromInt(0)
    var m = T.fromInt(0)
    let n = a.size()

    for(i in 0..n) {
        if(a[i] >= lower && a[i] <= upper) {
            res += a[i]
            m += T.fromInt(1)
        }
    }

    return res / m 
}

public func tmean<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> & Comparable<T> {
    if (limits.size != 2) {
        throw IllegalArgumentException("tmean: limits' size illegal.")
    }

    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    var res = T.fromInt(0)
    var m = T.fromInt(0)
    let n = a.size()

    let inc_l = inclusive[0]
    let inc_r = inclusive[1]
    
    if(inc_l == false && inc_r == true) {
        for(i in 0..n) {
            if(a[i] > lower && a[i] <= upper) {
                res += a[i]
                m += T.fromInt(1)
            }
        }
    } else if(inc_l == true && inc_r == false) {
        for(i in 0..n) {
            if(a[i] >= lower && a[i] < upper) {
                res += a[i]
                m += T.fromInt(1)
            }
        }
    } else if(inc_l == false && inc_r == false) {
        for(i in 0..n) {
            if(a[i] > lower && a[i] < upper) {
                res += a[i]
                m += T.fromInt(1)
            }
        }
    } else {
        for(i in 0..n) {
            if(a[i] >= lower && a[i] <= upper) {
                res += a[i]
                m += T.fromInt(1)
            }
        }
    }
    return res / m 
}

 
public func moment<T>(a: Vector<T>, K: Int64): T where T <: Float<T> {
    let k = T.fromInt(K)
    let a_mean = mean(a)
    let n = a.size()
    var res = T.fromInt(0)

    for(i in 0..n) {
        res += power((a[i] - a_mean), k)
    }

    return res / T.fromInt(n)
}

public func kstat<T>(a: Vector<T>, k: Int64): T where T <: Float<T> {
    let m = T.fromInt(a.size())
    if (k == 1) {
        return mean(a)
    } else if (k == 2) {
        return m / (m - T.fromInt(1)) * moment(a, 2)
    } else if (k == 3) {
        return m * m / (m - T.fromInt(1)) / (m - T.fromInt(2)) * moment(a, 3)
    } else if (k == 4) {
        let temp2 = moment(a, 2)
        let temp4 = moment(a, 4)
        return m * m * ((m + T.fromInt(1)) * temp4 - T.fromInt(3) * (m - T.fromInt(1)) * (temp2 * temp2)) / ((m - T.fromInt(1)) * (m - T.fromInt(2)) * (m - T.fromInt(3)))
    } else {
        throw IllegalArgumentException("kstat: k is illegal.")
    }
}

public func kstatvar<T>(a: Vector<T>, k: Int64): T where T <: Float<T> {
    let m = T.fromInt(a.size())
    if (k == 1) {
        return kstat(a, 2) / m
    } else if (k == 2) {
        return kstat(a, 4) * (m - T.fromInt(1)) / m / (m + T.fromInt(1)) +
               T.fromInt(2) * power(kstat<T>(a, 2), T.fromInt(2)) / (m + T.fromInt(1))
    } else {
        throw IllegalArgumentException("kstatvar: k is illegal.")
    }
}

/*
 * Compute the trimmed minimum.
 */
public func tmin<T>(a: Vector<T>, lowerlimit: T, inclusive: Bool): T where T <: Float<T> & Comparable<T> {
    var k = 0

    let n = a.size()
    for (i in 0..n) {
        if(a[i] > lowerlimit || (a[i] == lowerlimit && inclusive == true)) {
            k++
        }
    }

    if (k == 0) {
        throw IllegalArgumentException("tmin: no array values within given limits.")
    }
    
    let temp: Vector<T> = empty(k)
    var j = 0

    for (i in 0..n) {
        if (a[i] > lowerlimit || (a[i] == lowerlimit && inclusive == true)) {
            temp[j] = a[i]
            j++
        }
    }

    return min(temp)
}

public func tmin<T>(a: Vector<T>, lowerlimit: T): T where T <: Float<T> & Comparable<T> {
    return tmin(a, lowerlimit, true)
}

public func tmin<T>(a: Vector<T>): T where T <: Float<T> & Comparable<T> {
    return min(a)
}


/*
 *  Compute the trimmed maximum.
 */

public func tmax<T>(a: Vector<T>, upperlimit: T, inclusive: Bool): T where T <: Float<T> & Comparable<T> {
    var k = 0

    let n = a.size()
    for(i in 0..n) {
        if(a[i] < upperlimit || (a[i] == upperlimit && inclusive == true)) {
            k++
        }
    }

    if(k == 0) {
        throw IllegalArgumentException("tmax: no array values within given limits.")
    }
    
    let temp: Vector<T> = empty(k)
    var j = 0

    for(i in 0..n) {
        if(a[i] < upperlimit || (a[i] == upperlimit && inclusive == true)) {
            temp[j] = a[i]
            j++
        }
    }

    return max(temp)
}

public func tmax<T>(a: Vector<T>, upperlimit: T): T where T <: Float<T> & Comparable<T> { 
    return tmax(a, upperlimit, true)
}

public func tmax<T>(a: Vector<T>): T where T <: Float<T> & Comparable<T> {
    return max(a)
}


/*
 *  Compute the trimmed variance.
 */
public func tvar<T>(a: Vector<T>): T where T <: Float<T> { 
    return variance(a, ddof:1)
}

public func tvar<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> & Comparable<T> { 
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    let n = a.size()
    var k = 0

    for (i in 0..n) {
        if(a[i] >= lower && a[i] <= upper) {
            k++
        }
    }

    let temp: Vector<T> = empty(k)
    k = 0
    for (i in 0..n) {
        if (a[i] >= lower && a[i] <= upper) {
            temp[k] = a[i]
            k++
        }
    }

    return variance(temp, ddof:1)
}

public func tvar<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> & Comparable<T> { 
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    let n = a.size()
    var k = 0
    let inc_l = inclusive[0]
    let inc_r = inclusive[1]

    for (i in 0..n) {
        if (a[i] > lower && a[i] < upper) {
            k++
        }
        if (a[i] == lower && inc_l == true) {
            k++
        }
        if (a[i] == upper && inc_r == true) {
            k++
        }
    }

    let temp: Vector<T> = empty(k)
    k = 0
    for (i in 0..n) {
        if ((a[i] > lower && a[i] < upper) || (a[i] == lower && inc_l == true) ||
            (a[i] == upper && inc_r == true)) {
            temp[k] = a[i]
            k++
        }
    }

    return variance(temp, ddof:1)
}

/*
 *  Compute the trimmed sample standard deviation.
 */
public func tstd<T>(a: Vector<T>): T where T <: Float<T> & Comparable<T> { 
    return sqrt(tvar(a))
}

public func tstd<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> & Comparable<T> {
    return sqrt(tvar(a, limits))
}   

public func tstd<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> & Comparable<T> {
    return sqrt(tvar(a, limits, inclusive))
}   

/*
 * Compute the trimmed standard error of the mean.
 */
public func tsem<T>(a: Vector<T>): T where T <: Float<T> & Comparable<T> {
    let n = a.size()
    return tstd(a) / sqrt(T.fromInt(n))
}

public func tsem<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> & Comparable<T> {
    let n = a.size()
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    var k = 0
    for (i in 0..n) {
        if (a[i] >= lower && a[i] <= upper) {
            k++
        }
    }

    return tstd(a, limits) / sqrt(T.fromInt(k))
}

public func tsem<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> & Comparable<T> {
    let n = a.size()
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    var k = 0
    let inc_l = inclusive[0]
    let inc_r = inclusive[1]

    for (i in 0..n) {
        if (a[i] > lower && a[i] < upper) {
            k++
        }
        if (a[i] == lower && inc_l == true) {
            k++
        }
        if (a[i] == upper && inc_r == true) {
            k++
        }
    }

    return tstd(a, limits, inclusive) / sqrt(T.fromInt(k))
}

public func variation<T>(a: Vector<T>, ddof!:Int64 = 0): T where T <: Float<T> & Comparable<T> {
    return std(a, ddof:ddof) / mean(a)
}

@Test
public class TestSummaryBasic {
    @TestCase
    func testMean(): Unit {
        let a1 = vector<Float32>(10, { i => Float32(i) })
        @Assert(approxEqual(mean(a1), Float32(4.5)))

        let a2 = vector<Float32>(1000, { i => Float32(i) })
        @Assert(approxEqual(mean(a2), Float32(499.5)))

        let a3 = vector<Float64>(100000, { i => Float64(i) })
        @Assert(approxEqual(mean(a3), Float64(49999.5)))
    }

    @TestCase
    func testVariance(): Unit {
        let a1 = vector<Float32>(10, { i => Float32(i) })
        @Assert(approxEqual(variance(a1), Float32(8.25)))

        let a2 = vector<Float64>(1000, { i => Float64(i) })
        @Assert(approxEqual(variance(a2), Float64(83333.25), atol:1e-2))

        let a3 = vector<Float64>(100000, { i => Float64(i) })
        @Assert(approxEqual(variance(a3), Float64(833333333.25), atol:1e-2))
    }

    @TestCase
    func testCovariance(): Unit {
        let a1 = vector<Float32>(10, { i => Float32(i) })
        let b1 = vector<Float32>(10, { i => Float32(i+2) })
        @Assert(approxEqual(covariance(a1, b1), Float32(8.25)))

        let a2 = vector<Float64>(1000, { i => Float64(i) })
        let b2 = vector<Float64>(1000, { i => Float64(i+2) })
        @Assert(approxEqual(covariance(a2, b2), Float64(83333.25), atol:1e-2))

        let a3 = vector<Float64>(100000, { i => Float64(i) })
        let b3 = vector<Float64>(100000, { i => Float64(i+2) })
        @Assert(approxEqual(covariance(a3, b3), Float64(833333333.25), atol:1e-2))
    }

    @TestCase
    func testStd(): Unit {
        let a1 = vector<Float32>(10, { i => Float32(i) })
        @Assert(approxEqual(std(a1), Float32(2.872281), atol:1e-5))

        let a2 = vector<Float64>(1000, { i => Float64(i) })
        @Assert(approxEqual(std(a2), Float64(288.674990), atol:1e-6))

        let a3 = vector<Float64>(100000, { i => Float64(i) })
        @Assert(approxEqual(std(a3), Float64(28867.513458), atol:1e-6))
    }

    @TestCase
    func testDescribe1(): Unit {
        /*
         * import numpy as np
         * np.random.seed(2)
         * x = np.random.rand(10)
         */
        let m: Random = Random(2)
        let x = empty<Float64>(10)
        for (i in 0..10) {
            x[i] = m.nextFloat64()
        }
        let res = describe(x)
        @Assert(res.nobs == 10)
        @Assert(approxEqual(res.min, 0.025926, atol:1e-6))
        @Assert(approxEqual(res.max, 0.619271, atol:1e-6))
        @Assert(approxEqual(res.mean, 0.358801, atol:1e-6))
        @Assert(approxEqual(res.variance, 0.029690, atol:1e-6))
        // @Assert(approxEqual(res.skewness, -0.361485, atol:1e-6))
        @Assert(approxEqual(res.kurtosis, -0.347311, atol:1e-6))
    }

    @TestCase
    func testDescribe2(): Unit {
        let x = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0])
        let res = describe(x)
        @Assert(res.nobs == 10)
        @Assert(approxEqual(res.min, 1.0))
        @Assert(approxEqual(res.max, 10.0))
        @Assert(approxEqual(res.mean, 5.5))
        @Assert(approxEqual(res.variance, 9.166667, atol:1e-6))
        @Assert(approxEqual(res.skewness, 0.0))
        @Assert(approxEqual(res.kurtosis, -1.224242, atol:1e-6))
    }

    @TestCase
    func testMode(): Unit {
        let x = vector([1, 1, 2, 2, 3])
        let (v, count) = mode(x)
        @Assert(v == 1)
        @Assert(count == 2)
    }

    @TestCase
    func testMode2(): Unit {
        let x = vector([1, 1, 2, 2, 2, 3])
        let (v, count) = mode(x)
        @Assert(v == 2)
        @Assert(count == 3)
    }

    @TestCase
    func testGmean(): Unit {
        let a1 = vector([1.0, 4.0])
        @Assert(approxEqual(gmean(a1), 2.0, atol:1e-10))
        
        let a2 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
        @Assert(approxEqual(gmean(a2), 3.3800151591412964, atol:1e-10))

        let a3 = vector([1.0, 4.0, 7.0])
        let weight3 = vector([3.0, 1.0, 3.0])
        @Assert(approxEqual(gmean(a3, weight3), 2.80668351922014, atol:1e-10))

        let a4 = vector<Float32>([1.0, 4.0, 7.0])
        let weight4 = vector<Float32>([3.0, 1.0, 3.0])
        @Assert(approxEqual(gmean(a4, weight4), Float32(2.8066835), atol:1e-6))
    }

    @TestCase
    func testHmean(): Unit {
        let a1 = vector([1.0, 4.0])
        @Assert(approxEqual(hmean(a1), 1.6, atol:1e-10))
        
        let a2 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
        @Assert(approxEqual(hmean(a2), 2.6997245179063363, atol:1e-10))

        let a3 = vector([1.0, 4.0, 7.0])
        let weight = vector([3.0, 1.0, 3.0])
        @Assert(approxEqual(hmean(a3, weight), 1.9029126213592233, atol:1e-10))
    }

    @TestCase
    func testTmean(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })
        @Assert(approxEqual(tmean(a1), 9.5))
        @Assert(approxEqual(tmean(a1, [3.0, 17.0]), 10.0))
        @Assert(approxEqual(tmean(a1, [3.0, 17.0], [true, false]), 9.5))
    }

    @TestCase
    func testMoment(): Unit {
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
        @Assert(approxEqual(moment(a1, 1), 0.0))
        @Assert(approxEqual(moment(a1, 2), 2.0))
    }

    @TestCase
    func testKstat(): Unit {
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
        @Assert(approxEqual(kstat(a1, 1), 3.0))
        @Assert(approxEqual(kstat(a1, 2), 2.5))
        @Assert(approxEqual(kstat(a1, 3), 0.0))
        @Assert(approxEqual(kstat(a1, 4), -7.5))
    }

    @TestCase
    func testKstatvar(): Unit {
        let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
        @Assert(approxEqual(kstatvar(a1, 1), 0.5))
        @Assert(approxEqual(kstatvar(a1, 2), 1.0833333, atol:1e-6))
    }

    @TestCase
    func testTvar(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })
        @Assert(approxEqual(tvar(a1), 35.0))

        @Assert(approxEqual(tvar(a1, [3.0, 17.0]), 20.0))
    }

    @TestCase
    func testTmin(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })

        @Assert(approxEqual(tmin(a1), 0.0))
        @Assert(approxEqual(tmin(a1, 13.0), 13.0))
        @Assert(approxEqual(tmin(a1, 13.0, false), 14.0))
    }

    @TestCase
    func testTmax(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })

        @Assert(approxEqual(tmax(a1), 19.0))
        @Assert(approxEqual(tmax(a1, 13.0), 13.0))
        @Assert(approxEqual(tmax(a1, 13.0, false), 12.0))
    }

    @TestCase
    func testTstd(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })

        @Assert(approxEqual(tstd(a1),              5.9160797830996161, atol:1e-10))
        @Assert(approxEqual(tstd(a1, [3.0, 17.0]), 4.4721359549995796, atol:1e-10))
    }

    @TestCase
    func testTsem(): Unit {
        let a1 = vector<Float64>(20, { i => Float64(i) })

        @Assert(approxEqual(tsem(a1),              1.3228756555322954, atol:1e-10))
        @Assert(approxEqual(tsem(a1, [3.0, 17.0]), 1.1547005383792515, atol:1e-10))
    }

    @TestCase
    func testVariation(): Unit {
        let a1 = vector<Float64>([1.0, 2.0, 3.0, 4.0, 5.0])
        @Assert(approxEqual(variation(a1, ddof:1), 0.5270462766947299, atol:1e-10))
    }
}
