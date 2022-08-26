/* Special matrices */

package linear.special

from std import unittest.*
from std import unittest.testmacro.*

import numbers.Number
import numbers.Float
import numbers.Real
import numbers.power
import linear.Vector
import linear.vector
import linear.zeros
import linear.Matrix
import linear.matrix
import linear.empty
import linear.approxEqual
import stats.utils.comb
import utils.AssertionException


public func vander<T>(x: Vector<T>, N: Int64, increasing!:Bool = false): Matrix<T> where T <: Float<T> {
    let sz = x.size()
    let res = empty<T>(sz, N)
    for (i in 0..sz) {
        for (j in 0..N) {
            if (increasing) {
                res[i,j] = power(x[i], T.fromInt(j))
            } else {
                res[i,j] = power(x[i], T.fromInt(N-1-j))
            }
        }
    }
    return res
}

public func circulant<T>(x: Vector<T>): Matrix<T> where T <: Number<T> {
    let sz = x.size()
    let res = empty<T>(sz, sz)
    for (i in 0..sz) {
        for (j in 0..sz) {
            if (i + j < sz) {
                res[i,j] = x[i+j]
            } else {
                res[i,j] = x[i+j-sz]
            }
        }
    }
    return res
}

public func companion<T>(x: Vector<T>): Matrix<T> where T <: Float<T> {
    let sz = x.size() - 1
    let res = zeros<T>(sz, sz)
    for (i in 0..sz) {
        res[0,i] = T.fromInt(-1) * x[i+1] / x[0]
    }
    for (i in 1..sz) {
        res[i,i-1] = T.fromInt(1)
    }
    return res
}

public func fiedler<T>(x: Vector<T>): Matrix<T> where T <: Real<T> {
    let sz = x.size()
    let res = zeros<T>(sz, sz)
    for (i in 0..sz) {
        for (j in 0..sz) {
            res[i,j] = T.abs(x[i] - x[j])
        }
    }
    return res
}

public func hankel<T>(x: Vector<T>): Matrix<T> where T <: Number<T> {
    let sz = x.size()
    let res = zeros<T>(sz, sz)
    for (i in 0..sz) {
        for (j in 0..i+1) {
            res[j,i-j] = x[i]
        }
    }
    return res
}

public func hankel<T>(x: Vector<T>, y: Vector<T>): Matrix<T> where T <: Number<T> {
    let sx = x.size()
    let sy = y.size()
    let res = empty<T>(sx, sy)
    for (i in 0..sx) {
        for (j in 0..i+1) {
            res[j,i-j] = x[i]
        }
    }
    for (i in 0..sx) {
        for (j in sx-i..sy) {
            res[i,j] = y[j+i-sx+1]
        }
    }
    return res
}

public func hilbert<T>(N: Int64): Matrix<T> where T <: Float<T> {
    let res = empty<T>(N, N)
    for (i in 0..N) {
        for (j in 0..N) {
            res[i,j] = T.fromInt(1) / T.fromInt(i + j + 1)
        }
    }
    return res
}

public func leslie<T>(f: Vector<T>, s: Vector<T>): Matrix<T> where T <: Number<T> {
    let sz = f.size()
    if (s.size() != sz - 1) {
        throw AssertionException("leslie: size of vectors does not match")
    }

    let res = zeros<T>(sz, sz)
    for (i in 0..sz) {
        res[0,i] = f[i]
    }
    for (i in 0..sz-1) {
        res[i+1,i] = s[i]
    }
    return res
}

public func pascal(n: Int64, kind!:String="symmetric"): Matrix<Int64> {
    let res = zeros<Int64>(n, n)
    for (i in 0..n) {
        for (j in 0..n) {
            if (kind == "symmetric") {
                res[i,j] = comb(i+j, i)
            } else if (kind == "lower") {
                res[i,j] = comb(i, j)
            } else if (kind == "upper") {
                res[i,j] = comb(j, i)
            } else {
                throw AssertionException("pascal: unrecognized kind")
            }
        }
    }
    return res
}

@Test
public class TestSpecialMatrix {
    @TestCase
    func testVander(): Unit {
        let x = vector<Float64>([1.0, 2.0, 3.0, 5.0])
        let expected_res = matrix<Float64>([
            [1.0, 1.0, 1.0],
            [4.0, 2.0, 1.0],
            [9.0, 3.0, 1.0],
            [25.0, 5.0, 1.0]
        ])
        @Assert(approxEqual(vander(x, 3), expected_res))
    }

    @TestCase
    func testVanderIncreasing(): Unit {
        let x = vector<Float64>([1.0, 2.0, 3.0, 5.0])
        let expected_res = matrix<Float64>([
            [1.0, 1.0, 1.0],
            [1.0, 2.0, 4.0],
            [1.0, 3.0, 9.0],
            [1.0, 5.0, 25.0]
        ])
        @Assert(approxEqual(vander(x, 3, increasing:true), expected_res))
    }

    @TestCase
    func testCirculant(): Unit {
        let x = vector<Float64>([1.0, 2.0, 3.0])
        let expected_res = matrix<Float64>([
            [1.0, 2.0, 3.0],
            [2.0, 3.0, 1.0],
            [3.0, 1.0, 2.0]
        ])
        @Assert(approxEqual(circulant(x), expected_res))
    }

    @TestCase
    func testCompanion(): Unit {
        let x = vector<Float64>([1.0, -10.0, 31.0, -30.0])
        let expected_res = matrix<Float64>([
            [10.0, -31.0, 30.0],
            [1.0, 0.0, 0.0],
            [0.0, 1.0, 0.0]
        ])
        @Assert(approxEqual(companion(x), expected_res))
    }

    @TestCase
    func testCompanion2(): Unit {
        let x = vector<Float64>([2.0, -10.0, 31.0, -30.0])
        let expected_res = matrix<Float64>([
            [5.0, -15.5, 15.0],
            [1.0, 0.0, 0.0],
            [0.0, 1.0, 0.0]
        ])
        @Assert(approxEqual(companion(x), expected_res))
    }

    @TestCase
    func testFiedler(): Unit {
        let x = vector<Int64>([1, 4, 12, 45, 77])
        let expected_res = matrix<Int64>([
            [0, 3, 11, 44, 76],
            [3, 0, 8, 41, 73],
            [11, 8, 0, 33, 65],
            [44, 41, 33, 0, 32],
            [76, 73, 65, 32, 0]
        ])
        @Assert(fiedler(x) == expected_res)
    }

    @TestCase
    func testHankel(): Unit {
        let x = vector<Int64>([1, 17, 99])
        let expected_res = matrix<Int64>([
            [1, 17, 99],
            [17, 99, 0],
            [99, 0, 0]
        ])
        @Assert(hankel(x) == expected_res)
    }

    @TestCase
    func testHankel2(): Unit {
        let x = vector<Int64>([1, 2, 3, 4])
        let y = vector<Int64>([4, 7, 7, 8, 9])
        let expected_res = matrix<Int64>([
            [1, 2, 3, 4, 7],
            [2, 3, 4, 7, 7],
            [3, 4, 7, 7, 8],
            [4, 7, 7, 8, 9]
        ])
        @Assert(hankel(x, y) == expected_res)
    }

    @TestCase
    func testHilbert(): Unit {
        let expected_res = matrix<Float64>([
            [1.000000, 0.500000, 0.333333],
            [0.500000, 0.333333, 0.250000],
            [0.333333, 0.250000, 0.200000]
        ])
        @Assert(approxEqual(hilbert<Float64>(3), expected_res, atol:1e-6))
    }

    @TestCase
    func testLeslie(): Unit {
        let f = vector<Float64>([0.1, 2.0, 1.0, 0.1])
        let s = vector<Float64>([0.2, 0.8, 0.7])
        let expected_res = matrix<Float64>([
            [0.1, 2.0, 1.0, 0.1],
            [0.2, 0.0, 0.0, 0.0],
            [0.0, 0.8, 0.0, 0.0],
            [0.0, 0.0, 0.7, 0.0]
        ])
        @Assert(approxEqual(leslie(f, s), expected_res))
    }

    @TestCase
    func testPascal(): Unit {
        let expected_res = matrix<Int64>([
            [1, 1, 1, 1],
            [1, 2, 3, 4],
            [1, 3, 6, 10],
            [1, 4, 10, 20]
        ])
        @Assert(pascal(4) == expected_res)
    }

    @TestCase
    func testPascalLower(): Unit {
        let expected_res = matrix<Int64>([
            [1, 0, 0, 0],
            [1, 1, 0, 0],
            [1, 2, 1, 0],
            [1, 3, 3, 1]
        ])
        @Assert(pascal(4, kind:"lower") == expected_res)
    }

    @TestCase
    func testPascalUpper(): Unit {
        let expected_res = matrix<Int64>([
            [1, 1, 1, 1],
            [0, 1, 2, 3],
            [0, 0, 1, 3],
            [0, 0, 0, 1]
        ])
        @Assert(pascal(4, kind:"upper") == expected_res)
    }
}
