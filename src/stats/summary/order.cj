package scientific.stats.summary

import std.unittest.*
import std.unittest.testmacro.*

import scientific.numbers.*
import scientific.linear.*

func swap<T>(a: Vector<T>, i: Int64, j: Int64): Unit where T <: Float<T> {
    let tmp: T = a[i]
    a[i] = a[j]
    a[j] = tmp
}

func insertionSort<T>(a: Vector<T>, begin: Int64, end: Int64): Unit where T <: Float<T> & Comparable<T> {
    if (begin >= end) {
        return
    }
    for (i in (begin + 1)..(end + 1)) {
        var j = i
        while (j > begin) {
            let num_x = a[j]
            let num_y = a[j-1]
            if (num_x < num_y) {
                swap(a, j , j-1)
            } else {
                break
            }
            j--
        }
    }
}

func partition<T>(a: Vector<T>, begin: Int64, end: Int64, pivot: T): (Int64, Int64) where T <: Float<T> & Comparable<T> {
    var L = begin - 1
    var R = end + 1
    var cur = begin
    while (cur != R) {
        let b = a[cur]
        if (b > pivot){
            R--
            swap(a, cur, R)
        } else if (b < pivot) {
            L++
            swap(a, cur, L)
            cur++
        } else {
            cur++
        }
    }
    return (L+1, R-1)
}

func getMedian<T>(a: Vector<T>, begin: Int64, end: Int64): T where T <: Float<T> & Comparable<T> {
    insertionSort(a, begin, end);
    let sum = end + begin
    let mid = (sum / 2) + (sum % 2)
    return a[mid]
}

func medianOfMedians<T>(a: Vector<T>, begin: Int64, end: Int64): T where T <: Float<T> & Comparable<T> {
    let num: Int64 = end - begin + 1
    let offset: Int64
    if (num % 5 == 0) {
        offset = 0
    } else {
        offset = 1
    }
    let medians_length: Int64 = num / 5 + offset
    var medians: Vector<T> = empty(medians_length)
    for (i in 0..medians_length) {
        let beginI = begin + i * 5
        let endI = beginI + 4
        medians[i] = getMedian(a, beginI, min(endI, end))
    }
    return BFPRT(medians, 0, medians_length - 1, medians_length / 2)
}

func BFPRT<T>(a: Vector<T>, begin: Int64, end: Int64, i: Int64): T where T <: Float<T> & Comparable<T> {
    if (begin == end) {
        return a[begin]
    }
    let pivot = medianOfMedians(a, begin, end)
    let (l, r) = partition(a, begin, end, pivot)
    if (i >= l && i <= r) {
        return a[i]
    } else if (i < l) {
        return BFPRT(a, begin, l-1, i);
    } else {
        return BFPRT(a, r+1, end, i);
    }
} 

func middle<T>(a: Vector<T>, begin: Int64, end: Int64): T where T <: Float<T> & Comparable<T> {
    let num = end - begin + 1
    if (num % 2 == 1){
        return BFPRT(a, begin, end, (begin + end) / 2)
    } else {
        let i = (begin + end) / 2
        let j = (begin + end + 1) / 2
        return (BFPRT(a, begin, end, i) + BFPRT(a, begin, end, j)) / T.fromInt(2)
    }
}

func percentile<T>(a: Vector<T>, percent: T): T where T <: Float<T> & Comparable<T> {
    let len = a.size()
    let n = T.fromInt(len)
    var id: Int64 = 1
    for (i in 1..len+1) {
        if (abs(T.fromInt(i) / n - percent) < abs(T.fromInt(id) / n - percent)) {
            id = i
        }
    }
    return BFPRT(a, 0, len - 1, id - 1)
}

@Test
public class TestSummaryOrder {
    @TestCase
    func testMiddle(): Unit {
        let a1 = vector<Float32>(100, { i => Float32(i) })
        @Assert(approxEqual(middle(a1, 0, 99), Float32(49.5)))

        let a2 = vector<Float32>(10000, { i => Float32(i) })
        @Assert(approxEqual(middle(a2, 0, 9999), Float32(4999.5)))

        let a3 = vector<Float32>(100000, { i => Float32(i) })
        @Assert(approxEqual(middle(a3, 0, 99999), Float32(49999.5)))
    }

    @TestCase
    func testPercentile(): Unit {
        let a1 = vector<Float32>([5.0, -2.0, 3.0, 4.0, -10.0])
        @Assert(approxEqual(percentile(a1, Float32(0.39)), Float32(-2.0)))

        let a2 = vector<Float32>(
            [10.1, 79.2, 48.8, -20.9, -88.4, -32.7, -8.5, -1.4, 34.2, 31.1]
        )
        @Assert(approxEqual(percentile(a2, Float32(0.5)), Float32(-1.4)))

        let a3 = vector<Float32>(
            [2.9, 0.1, -0.1, -0.2, 0.3, 22.1, -0.5, 3.2, 3.1, 62.3,
             -12.8, -7.7, 7.7, 77.7, -77.7]
        )
        @Assert(approxEqual(percentile(a3, Float32(0.7)), Float32(3.1)))
    }
}
