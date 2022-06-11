package stats.stattest

/* Rank tests and related functions. */

from std import collection.*

import numbers.Real
import linear.assertApproxEqual
import linear.sorted


public func rankdata<T>(a: Vector<T>, method!:String = "average"): Vector<Float64> where T <: Real<T> & Comparable<T> & Hashable {
    let size = a.getSize()

    let rank_map = HashMap<T, Float64>()

    // First, sort the vector
    let sorted_a: Vector<T> = sorted<T>(a)

    // Now, go over sorted_a and obtain the ranks of each entry,
    // store them in rank_map.
    var id: Int64 = 0
    var range_count: Int64 = 0
    while (id < size) {
        var id2 = id + 1
        while (id2 < size && sorted_a[id2] == sorted_a[id]) {
            id2++
        }
        // The current range of equal elements is [id, id2).
        var cur_rank: Float64
        if (method == "average") {
            cur_rank = Float64(id + id2 + 1) / 2.0
        } else if (method == "min") {
            cur_rank = Float64(id + 1)
        } else if (method == "max") {
            cur_rank = Float64(id2)
        } else if (method == "dense") {
            cur_rank = Float64(range_count + 1)
        } else if (method == "ordinal") {
            cur_rank = Float64(id + 1)  // to be adjusted later
        } else {
            throw IllegalArgumentException("rankdata: unknown method")
        }
        rank_map.put(sorted_a[id], cur_rank)
        range_count++
        id = id2
    }

    // Now use rank_map to obtain rank for all elements in a.
    let ranks = Vector<Float64>(size)
    for (i in 0..size) {
        ranks[i] = rank_map[a[i]]
        if (method == "ordinal") {
            rank_map[a[i]] += 1.0
        }
    }
    return ranks
}

public func tiecorrect(a: Vector<Float64>): Float64 {
    let size = a.getSize()

    // First, sort the vector
    let sorted_a: Vector<Float64> = sorted<Float64>(a)

    // Compute sizes of ranges
    var id: Int64 = 0
    var ranges = ArrayList<Float64>()
    while (id < size) {
        var id2 = id + 1
        while (id2 < size && sorted_a[id2] == sorted_a[id]) {
            id2++
        }
        ranges.append(Float64(id2 - id))
        id = id2
    }
    var cnt = Vector<Float64>(ranges.toArray())
    return 1.0 - sum(power(cnt, 3.0) - cnt) / (pow(Float64(size), 3.0) - Float64(size))
}

public func testRankdata() {
    let a1 = Vector<Int64>([0, 2, 3, 2])
    let r1 = rankdata(a1)
    assertApproxEqual(r1, Vector<Float64>([1.0, 2.5, 4.0, 2.5]))

    let r2 = rankdata(a1, method: "min")
    assertApproxEqual(r2, Vector<Float64>([1.0, 2.0, 4.0, 2.0]))

    let r3 = rankdata(a1, method: "max")
    assertApproxEqual(r3, Vector<Float64>([1.0, 3.0, 4.0, 3.0]))

    let r4 = rankdata(a1, method: "dense")
    assertApproxEqual(r4, Vector<Float64>([1.0, 2.0, 3.0, 2.0]))

    let r5 = rankdata(a1, method: "ordinal")
    assertApproxEqual(r5, Vector<Float64>([1.0, 2.0, 4.0, 3.0]))
}

public func testTieCorrect() {
    let a1 = Vector<Float64>([1.0, 2.5, 2.5, 4.0])
    assertApproxEqual(tiecorrect(a1), 0.9)

    let a2 = Vector<Int64>([1, 3, 2, 4, 5, 7, 2, 8, 4])
    let r2 = rankdata(a2)
    assertApproxEqual(tiecorrect(r2), 0.9833333333333333, atol:1e-10)
}

public func testRanktest() {
    testRankdata()
    testTieCorrect()
}
