package stats.summary

from std import math.*
import numbers.Float
import numbers.sqrt
import numbers.power
import numbers.log
import numbers.exp
import numbers.power
import numbers.assertApproxEqual
import linear.empty
import linear.Vector
import linear.max
import linear.min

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

public func covariance<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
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

    var n = T.fromInt(len)
    return sab / n - (sa / n) * (sb / n)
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

public func tmean<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> {
    if (limits.size() != 2) {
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

public func tmean<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> {
    if (limits.size() != 2) {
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
public func tmin<T>(a: Vector<T>, lowerlimit: T, inclusive: Bool): T where T <: Float<T> { 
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

public func tmin<T>(a: Vector<T>, lowerlimit: T): T where T <: Float<T> {
    return tmin(a, lowerlimit, true)
}

public func tmin<T>(a: Vector<T>): T where T <: Float<T> {
    return min(a)
}


/*
 *  Compute the trimmed maximum.
 */

public func tmax<T>(a: Vector<T>, upperlimit: T, inclusive: Bool): T where T <: Float<T> { 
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

public func tmax<T>(a: Vector<T>, upperlimit: T): T where T <: Float<T> { 
    return tmax(a, upperlimit, true)
}

public func tmax<T>(a: Vector<T>): T where T <: Float<T> { 
    return max(a)
}


/*
 *  Compute the trimmed variance.
 */
public func tvar<T>(a: Vector<T>): T where T <: Float<T> { 
    return variance(a, ddof:1)
}

public func tvar<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> { 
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

public func tvar<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> { 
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
public func tstd<T>(a: Vector<T>): T where T <: Float<T>  { 
    return sqrt(tvar(a))
}

public func tstd<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> { 
    return sqrt(tvar(a, limits))
}   

public func tstd<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> { 
    return sqrt(tvar(a, limits, inclusive))
}   

/*
 * Compute the trimmed standard error of the mean.
 */
public func tsem<T>(a: Vector<T>): T where T <: Float<T>  { 
    let n = a.size()
    return tstd(a) / sqrt(T.fromInt(n))
}

public func tsem<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T>  { 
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

public func tsem<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T>  { 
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

public func variation<T>(a: Vector<T>, ddof!:Int64 = 0): T where T <: Float<T> {
    return std(a, ddof:ddof) / mean(a)
}

public func testMean(): Unit {
    print("    - testMean\n")
    let a1 = vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(mean(a1), Float32(4.5))

    let a2 = vector<Float32>(1000, { i => Float32(i) })
    assertApproxEqual(mean(a2), Float32(499.5))

    let a3 = vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(mean(a3), Float64(49999.5))
}

public func testVariance() {
    print("    - testVariance\n")
    let a1 = vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(variance(a1), Float32(8.25))

    let a2 = vector<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(variance(a2), Float64(83333.25), atol:1e-2)

    let a3 = vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(variance(a3), Float64(833333333.25), atol:1e-2)
}

public func testCovariance() {
    print("    - testCovariance\n")
    let a1 = vector<Float32>(10, { i => Float32(i) })
    let b1 = vector<Float32>(10, { i => Float32(i+2) })
    assertApproxEqual(covariance(a1, b1), Float32(8.25))

    let a2 = vector<Float64>(1000, { i => Float64(i) })
    let b2 = vector<Float64>(1000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a2, b2), Float64(83333.25), atol:1e-2)

    let a3 = vector<Float64>(100000, { i => Float64(i) })
    let b3 = vector<Float64>(100000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a3, b3), Float64(833333333.25), atol:1e-2)
}

public func testStd() {
    print("    - testStd\n")
    let a1 = vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(std(a1), Float32(2.872281), atol:1e-5)

    let a2 = vector<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(std(a2), Float64(288.674990), atol:1e-6)

    let a3 = vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(std(a3), Float64(28867.513458), atol:1e-6)
}

public func tesGmean() {
    print("    - testGmean\n")
    let a1 = vector([1.0, 4.0])
    assertApproxEqual(gmean(a1), 2.0, atol:1e-10)
    
    let a2 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
    assertApproxEqual(gmean(a2), 3.3800151591412964, atol:1e-10)

    let a3 = vector([1.0, 4.0, 7.0])
    let weight3 = vector([3.0, 1.0, 3.0])
    assertApproxEqual(gmean(a3, weight3), 2.80668351922014, atol:1e-10)

    let a4 = vector<Float32>([1.0, 4.0, 7.0])
    let weight4 = vector<Float32>([3.0, 1.0, 3.0])
    assertApproxEqual(gmean(a4, weight4), Float32(2.8066835), atol:1e-6)
}

public func tesHmean() {
    print("    - testHmean\n")
    let a1 = vector([1.0, 4.0])
    assertApproxEqual(hmean(a1), 1.6, atol:1e-10)
    
    let a2 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
    assertApproxEqual(hmean(a2), 2.6997245179063363, atol:1e-10)

    let a3 = vector([1.0, 4.0, 7.0])
    let weight = vector([3.0, 1.0, 3.0])
    assertApproxEqual(hmean(a3, weight), 1.9029126213592233, atol:1e-10)
}

public func tesTmean() {
    print("    - testTmean\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })
    assertApproxEqual(tmean(a1), 9.5)

    assertApproxEqual(tmean(a1, [3.0, 17.0]), 10.0)

    assertApproxEqual(tmean(a1, [3.0, 17.0], [true, false]), 9.5)
}

public func testMoment() {
    print("    - testMoment\n")
    let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
    assertApproxEqual(moment(a1, 1), 0.0)
    assertApproxEqual(moment(a1, 2), 2.0)
}

public func testKstat() {
    print("    - testKstat\n")
    let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
    assertApproxEqual(kstat(a1, 1), 3.0)
    assertApproxEqual(kstat(a1, 2), 2.5)
    assertApproxEqual(kstat(a1, 3), 0.0)
    assertApproxEqual(kstat(a1, 4), -7.5)
}

public func testKstatvar() {
    print("    - testKstatvar\n")
    let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0])
    assertApproxEqual(kstatvar(a1, 1), 0.5)
    assertApproxEqual(kstatvar(a1, 2), 1.0833333, atol:1e-6)
}

public func testTvar() {
    print("    - testTvar\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })
    assertApproxEqual(tvar(a1), 35.0)

    assertApproxEqual(tvar(a1, [3.0, 17.0]), 20.0)
}

public func testTmin() {
    print("    - testTmin\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tmin(a1), 0.0)
    assertApproxEqual(tmin(a1, 13.0), 13.0)
    assertApproxEqual(tmin(a1, 13.0, false), 14.0)
}


public func testTmax() {
    print("    - testTmax\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tmax(a1), 19.0)
    assertApproxEqual(tmax(a1, 13.0), 13.0)
    assertApproxEqual(tmax(a1, 13.0, false), 12.0)
}

public func testTstd() {
    print("    - testTstd\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tstd(a1),              5.9160797830996161, atol:1e-10)
    assertApproxEqual(tstd(a1, [3.0, 17.0]), 4.4721359549995796, atol:1e-10)
}

public func testTsem() {
    print("    - testTsem\n")
    let a1 = vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tsem(a1),              1.3228756555322954, atol:1e-10)
    assertApproxEqual(tsem(a1, [3.0, 17.0]), 1.1547005383792515, atol:1e-10)
}

public func testVariation() {
    print("    - testVariation\n")
    let a1 = vector<Float64>([1.0, 2.0, 3.0, 4.0, 5.0])
    assertApproxEqual(variation(a1, ddof:1), 0.5270462766947299, atol:1e-10)
}

public func testSummaryBasic() {
    print("  + testSummaryBasic\n")
    testMean()
    testVariance()
    testCovariance()
    testStd()
    tesGmean()
    tesHmean() 
    tesTmean() 
    testMoment() 
    testKstat()
    testKstatvar()
    testTvar()
    testTmin()
    testTmax()
    testTstd()
    testTsem()
    testVariation()
}
