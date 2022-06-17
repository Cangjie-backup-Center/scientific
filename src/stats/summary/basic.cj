package stats.summary

from std import math.*
import numbers.Float
import numbers.sqrt
import numbers.power
import numbers.log
import numbers.exp
import numbers.assertApproxEqual
import linear.empty
import linear.Vector

public func mean<T>(a: Vector<T>): T where T <: Float<T> {
    let len = a.getSize()
    var sum = T.fromFloat(0.0)
    for (i in 0..len) {
        sum = sum + a[i]
    }
    return sum / T.fromInt(len)
}

public func gmean<T>(a: Vector<T>): T where T <: Float<T> {
    var res = T.fromFloat(1.0)
    let n = a.getSize()
    for(i in 0..n){
        res *= a[i]
    }

    return power(res, T.fromFloat(1.0) / T.fromInt(n))
}

public func gmean<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
    if (a.getSize() != b.getSize()) {
        throw IllegalArgumentException("gmean: data incompatible with weight.")
    }

    let n = a.getSize()
    var temp1 = T.fromFloat(0.0)
    var temp2 = T.fromFloat(0.0)
    for(i in 0..n) {
        temp1 += b[i] * log(a[i])
        temp2 += b[i]
    }
    return exp(temp1 / temp2)
}

public func hmean<T>(a: Vector<T>): T where T <: Float<T> {
    var res = T.fromFloat(0.0)
    let n = a.getSize()
    for(i in 0..n){
        res += T.fromFloat(1.0) / a[i]
    }

    return T.fromInt(n) / res
}

public func hmean<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
    if (a.getSize() != b.getSize()) {
        throw IllegalArgumentException("hmean: data incompatible with weight.")
    }

    let n = a.getSize()
    var temp1 = T.fromFloat(0.0)
    var temp2 = T.fromFloat(0.0)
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

    var res = T.fromFloat(0.0)
    var m = T.fromFloat(0.0)
    let n = a.getSize()

    for(i in 0..n) {
        if(a[i] >= lower && a[i] <= upper) {
            res += a[i]
            m += T.fromFloat(1.0)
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

    var res = T.fromFloat(0.0)
    var m = T.fromFloat(0.0)
    let n = a.getSize()

    let inc_l = inclusive[0]
    let inc_r = inclusive[1]
    
    if(inc_l == false && inc_r == true) {
        for(i in 0..n) {
            if(a[i] > lower && a[i] <= upper) {
                res += a[i]
                m += T.fromFloat(1.0)
            }
        }
    } else if(inc_l == true && inc_r == false) {
        for(i in 0..n) {
            if(a[i] >= lower && a[i] < upper) {
                res += a[i]
                m += T.fromFloat(1.0)
            }
        }
    } else if(inc_l == false && inc_r == false) {
        for(i in 0..n) {
            if(a[i] > lower && a[i] < upper) {
                res += a[i]
                m += T.fromFloat(1.0)
            }
        }
    } else {
        for(i in 0..n) {
            if(a[i] >= lower && a[i] <= upper) {
                res += a[i]
                m += T.fromFloat(1.0)
            }
        }
    }
    return res / m 
}

 
public func moment<T>(a: Vector<T>, K: Int64): T where T <: Float<T> {
    let k = T.fromInt(K)
    let a_mean = mean(a)
    let n = a.getSize()
    var res = T.fromFloat(0.0)

    for(i in 0..n) {
        res += power((a[i] - a_mean), k)
    }

    return res / T.fromInt(n)
}

public func kstat<T>(a: Vector<T>, k:Int64): T where T <: Float<T> {
    if (k < 1 || k > 4) {
        throw IllegalArgumentException("kstat: k illegal.")
    }

    let m = T.fromInt(a.getSize())

    if (k == 1) {
        return mean(a)
    } else if (k == 2) {
        return m / (m - T.fromFloat(1.0)) * moment(a, 2)
    } else if (k == 3) {
        return m * m / (m - T.fromFloat(1.0)) / (m - T.fromFloat(2.0)) * moment(a, 3)
    } else {
        let temp2 = moment(a, 2)
        let temp4 = moment(a, 4)
        return m * m * ((m + T.fromFloat(1.0)) * temp4 - T.fromFloat(3.0) * (m - T.fromFloat(1.0)) * (temp2 * temp2)) / ((m - T.fromFloat(1.0)) * (m - T.fromFloat(2.0)) * (m - T.fromFloat(3.0)))
    }
}

/*
 * Compute the trimmed minimum.
 */
public func tmin<T>(a: Vector<T>, lowerlimit: T, inclusive: Bool): T where T <: Float<T> { 
    var k = 0

    let n = a.getSize()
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

    return minValue(temp)
}

public func tmin<T>(a: Vector<T>, lowerlimit: T): T where T <: Float<T> {
    return tmin(a, lowerlimit, true)
}

public func tmin<T>(a: Vector<T>): T where T <: Float<T> {
    return minValue(a)
}


/*
 *  Compute the trimmed maximum.
 */

public func tmax<T>(a: Vector<T>, upperlimit: T, inclusive: Bool): T where T <: Float<T> { 
    var k = 0

    let n = a.getSize()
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

    return maxValue(temp)
}

public func tmax<T>(a: Vector<T>, upperlimit: T): T where T <: Float<T> { 
    return tmax(a, upperlimit, true)
}

public func tmax<T>(a: Vector<T>): T where T <: Float<T> { 
    return maxValue(a)
}


/*
 *  Compute the trimmed variance.
 */
public func tvar<T>(a: Vector<T>): T where T <: Float<T> { 
    return sampleVariance(a)
}

public func tvar<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T> { 
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    let n = a.getSize()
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

    return sampleVariance(temp)
}

public func tvar<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T> { 
    let lower = limits[0]
    let upper = limits[1]
    if (lower > upper) {
        throw IllegalArgumentException("tmean: limits' lower > upper.")
    }

    let n = a.getSize()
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

    return sampleVariance(temp)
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
    let n = a.getSize()
    return tstd(a) / sqrt(T.fromInt(n))
}


public func tsem<T>(a: Vector<T>, limits: Array<T>): T where T <: Float<T>  { 
    let n = a.getSize()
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

    return tstd(a, limits) / sqrt(T.fromFloat(Float64(k)))
}

public func tsem<T>(a: Vector<T>, limits: Array<T>, inclusive: Array<Bool>): T where T <: Float<T>  { 
    let n = a.getSize()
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

    return tstd(a, limits, inclusive) / sqrt(T.fromFloat(Float64(k)))
}


/*
 *  Compute the sample variance.
 */
func sampleVariance<T>(a: Vector<T>): T where T <: Float<T> {
    let len = a.getSize()
    var avg = mean(a)
    var sum = T.fromFloat(0.0)
    for (i in 0..len) {
        var diff = a[i] - avg
        sum = sum + diff * diff
    }
    return sum / T.fromInt(len - 1)
}

/*
 *  Compute the minimum.
 */
func minValue<T>(a: Vector<T>): T where T <: Float<T> {
    var res = a[0]
    let n = a.getSize()

    for (i in 1..n) {
        if (res > a[i]) {
            res = a[i]
        }
    }

    return res 
}

/*
 *  Compute the maximum.
 */
func maxValue<T>(a: Vector<T>): T where T <: Float<T> {
    var res = a[0]
    let n = a.getSize()

    for (i in 1..n) {
        if (res < a[i]) {
            res = a[i]
        }
    }

    return res 
}

public func variance<T>(a: Vector<T>): T where T <: Float<T> {
    let len = a.getSize()
    var avg = mean(a)
    var sum = T.fromFloat(0.0)
    for (i in 0..len) {
        var diff = a[i] - avg
        sum = sum + diff * diff
    }
    return sum / T.fromInt(len)
}

public func covariance<T>(a: Vector<T>, b: Vector<T>): T where T <: Float<T> {
    if (!(a.getSize() == b.getSize())) {
        throw IllegalArgumentException("covariance: input must be vectors of same size.")
    }

    let len = a.getSize()
    var sa = T.fromFloat(0.0)
    var sb = T.fromFloat(0.0)
    var sab = T.fromFloat(0.0)
    for (i in 0..len) {
        sa = sa + a[i]
        sb = sb + b[i]
        sab = sab + a[i] * b[i]
    }

    var n = T.fromInt(len)
    return sab / n - (sa / n) * (sb / n)
}

public func std<T>(a: Vector<T>): T where T <: Float<T> {
    return sqrt(variance(a))
}

public func testMean(): Unit {
    print("    - testMean\n")
    let a1 = Vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(mean(a1), Float32(4.5))

    let a2 = Vector<Float32>(1000, { i => Float32(i) })
    assertApproxEqual(mean(a2), Float32(499.5))

    let a3 = Vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(mean(a3), Float64(49999.5))
}

public func testVariance() {
    print("    - testVariance\n")
    let a1 = Vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(variance(a1), Float32(8.25))

    let a2 = Vector<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(variance(a2), Float64(83333.25), atol:1e-2)

    let a3 = Vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(variance(a3), Float64(833333333.25), atol:1e-2)
}

public func testCovariance() {
    print("    - testCovariance\n")
    let a1 = Vector<Float32>(10, { i => Float32(i) })
    let b1 = Vector<Float32>(10, { i => Float32(i+2) })
    assertApproxEqual(covariance(a1, b1), Float32(8.25))

    let a2 = Vector<Float64>(1000, { i => Float64(i) })
    let b2 = Vector<Float64>(1000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a2, b2), Float64(83333.25), atol:1e-2)

    let a3 = Vector<Float64>(100000, { i => Float64(i) })
    let b3 = Vector<Float64>(100000, { i => Float64(i+2) })
    assertApproxEqual(covariance(a3, b3), Float64(833333333.25), atol:1e-2)
}

public func testStd() {
    print("    - testStd\n")
    let a1 = Vector<Float32>(10, { i => Float32(i) })
    assertApproxEqual(std(a1), Float32(2.872281), atol:1e-5)

    let a2 = Vector<Float64>(1000, { i => Float64(i) })
    assertApproxEqual(std(a2), Float64(288.674990), atol:1e-6)

    let a3 = Vector<Float64>(100000, { i => Float64(i) })
    assertApproxEqual(std(a3), Float64(28867.513458), atol:1e-6)
}

public func tesGmean() {
    print("    - testGmean\n")
    let a1 = Vector([1.0, 4.0])
    assertApproxEqual(gmean(a1), 2.0, atol:1e-6)
    
    let a2 = Vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
    assertApproxEqual(gmean(a2), 3.3800151591412964, atol:1e-6)

    let a3 = Vector([1.0, 4.0, 7.0])
    let weight3 = Vector([3.0, 1.0, 3.0])
    assertApproxEqual(gmean(a3, weight3), 2.80668351922014, atol:1e-6)

    let a4 = Vector<Float32>([1.0, 4.0, 7.0])
    let weight4 = Vector<Float32>([3.0, 1.0, 3.0])
    assertApproxEqual(gmean(a4, weight4), Float32(2.8066835), atol:1e-6)
}

public func tesHmean() {
    print("    - testHmean\n")
    let a1 = Vector([1.0, 4.0])
    assertApproxEqual(hmean(a1), 1.6, atol:1e-6)
    
    let a2 = Vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
    assertApproxEqual(hmean(a2), 2.6997245179063363, atol:1e-6)

    let a3 = Vector([1.0, 4.0, 7.0])
    let weight = Vector([3.0, 1.0, 3.0])
    assertApproxEqual(hmean(a3, weight), 1.9029126213592233, atol:1e-6)
}

public func tesTmean() {
    print("    - testTmean\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })
    assertApproxEqual(tmean(a1), 9.5, atol:1e-6)

    assertApproxEqual(tmean(a1, [3.0, 17.0]), 10.0, atol:1e-6)

    assertApproxEqual(tmean(a1, [3.0, 17.0], [true, false]), 9.5, atol:1e-6)
}

public func testMoment() {
    print("    - testMoment\n")
    let a1 = Vector([1.0, 2.0, 3.0, 4.0, 5.0])
    assertApproxEqual(moment(a1, 1), 0.0, atol:1e-6)

    assertApproxEqual(moment(a1, 2), 2.0, atol:1e-6)
}

public func testTvar() {
    print("    - testTvar\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })
    assertApproxEqual(tvar(a1), 35.0, atol:1e-6)

    assertApproxEqual(tvar(a1, [3.0, 17.0]), 20.0, atol:1e-6)
}

public func testTmin() {
    print("    - testTmin\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tmin(a1), 0.0, atol:1e-6)
    assertApproxEqual(tmin(a1, 13.0), 13.0, atol:1e-6)
    assertApproxEqual(tmin(a1, 13.0, false), 14.0, atol:1e-6)
}


public func testTmax() {
    print("    - testTmax\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tmax(a1), 19.0, atol:1e-6)
    assertApproxEqual(tmax(a1, 13.0), 13.0, atol:1e-6)
    assertApproxEqual(tmax(a1, 13.0, false), 12.0, atol:1e-6)
}

public func testTstd() {
    print("    - testTstd\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tstd(a1),              5.9160797830996161, atol:1e-6)
    assertApproxEqual(tstd(a1, [3.0, 17.0]), 4.4721359549995796, atol:1e-6)
}

public func testTsem() {
    print("    - testTsem\n")
    let a1 = Vector<Float64>(20, { i => Float64(i) })

    assertApproxEqual(tsem(a1),              1.3228756555322954, atol:1e-6)
    assertApproxEqual(tsem(a1, [3.0, 17.0]), 1.1547005383792515, atol:1e-6)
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
    testTvar()
    testTmin()
    testTmax()
    testTstd()
    testTsem()
}
