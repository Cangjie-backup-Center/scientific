package linear.benchmarks

from std import format.*
from std import time.*

import utils.assertEqual
import stats.random.Random
import stats.normal.randn
import linear.*

public func multPerformance(dim: Int64, seed: Int64): Float64 {
    let m = Random(UInt32(seed))
    print("Testing multiplication with dimension ${dim} and seed ${seed}:\n")

    var total_ms = 0.0
    let LAPACK_COL_MAJOR: Int64 = 102
    let lda = dim
    let ldb = dim
    let nrhs: Int64 = 1

    let A = randn(m, dim, dim, 0.0, 1.0)
    let B = randn(m, dim, dim, 0.0, 1.0)

    let start = Time.now()
    let X = A * B
    let exectime = Time.since(start)
    total_ms += Float64(exectime.microseconds()) / 1000.0
    print("Time taken: ${total_ms.format("3.3")} ms\n")
    return total_ms
}

public func solvePerformance(dim: Int64, seed: Int64): Float64 {
    let m = Random(UInt32(seed))
    print("Testing solve with dimension ${dim} and seed ${seed}:\n")

    var total_ms = 0.0
    let LAPACK_COL_MAJOR: Int64 = 102
    let lda = dim
    let ldb = dim
    let nrhs: Int64 = 1

    let A = randn(m, dim, dim, 0.0, 1.0)
    let B = randn(m, dim, 0.0, 1.0)

    let start = Time.now()
    let X = solve(A, B)
    let exectime = Time.since(start)
    total_ms += Float64(exectime.microseconds()) / 1000.0
    print("Time taken: ${total_ms.format("3.3")} ms\n")
    return total_ms
}


public func invPerformance(dim: Int64, seed: Int64): Float64 {
    let m = Random(UInt32(seed))

    print("Testing inv with dimension ${dim} and seed ${seed}:\n")

    var total_ms = 0.0
    let A = randn(m, dim, dim, 0.0, 1.0)
    let start = Time.now()
    var invA = inv(A)

    let exectime = Time.since(start)
    total_ms += Float64(exectime.microseconds()) / 1000.0
    print("Time taken: ${total_ms.format("3.3")} ms\n")
    return total_ms
}
