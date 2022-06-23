package linear.benchmarks

from std import format.*
from std import time.*

import stats.random.Random
import stats.normal.randn
import linear.*

public func testTensorLarge() {
    let m = Random(2)
    print("Multiplication of two random matrices\n")
    let dims = [100, 200, 300, 400, 500]
    for (dim in dims) {
        let a = randn(m, dim, dim, 0.0, 1.0)
        let b = randn(m, dim, dim, 0.0, 1.0)

        let start = Time.now()
        let c = a * b
        let exectime = Time.since(start)
        let ms = Float64(exectime.microseconds()) / 1000.0
        print("Dimension ${dim}, time taken: ${ms} ms\n")
    }
}

public func dgeslPerformance() {
    let m = Random(2)

    print("Testing performance of dgesl:\n")
    let dims = [1000, 2000, 3000, 4000, 5000]
    let job: Int64 = 0
    let repeat = 1
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let b = randn(m, dim, 0.0, 1.0)
            var ipvt = vector<Int64>(dim, { i => Int64(0) })
            let start = Time.now()
            let info = dgefa(a, ipvt)
            assertEqual(info, 0)
            dgesl(a, b, ipvt, job)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")
    }
}

public func testDgeslLarge() {
    let m = Random(2)

    print("Solution of linear systems\n")
    let dims = [100, 200, 300, 400, 500]
    let job: Int64 = 0
    let repeat = 100
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let b = randn(m, dim, 0.0, 1.0)
            var ipvt = zeros<Int64>(dim)
            let start = Time.now()
            let info = dgefa(a, ipvt)
            assertEqual(info, 0)
            dgesl(a, b, ipvt, job)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms} ms\n")
    }
}

public func dchdcPerformance() {
    let m = Random(2)
    
    print("Testing performance of dchdc:\n")
    let dims = [1000, 2000, 3000, 4000, 5000]
    let repeat = 1
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let at = a.transpose()
            let b = a + at
            let neyen = Float64(dim) * eye<Float64>(dim)
            let c = neyen + b
            let start = Time.now()
            let info = dchdc(c)
            assertEqual(info, dim)
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")
    }

}

public func dgemmPerformance() {
    let m = Random(2)
    
    print("Testing performance of dgemm:\n")
    let dim = 2000
    let repeat = 1
    var total_ms = 0.0
    
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            
            let b = randn(m, dim, dim, 0.0, 1.0)
            let start = Time.now()
            let c = a * b
            let exectime = Time.since(start)
            total_ms += Float64(exectime.microseconds()) / 1000.0
        }
        let avg_ms = total_ms / Float64(repeat)
        print("Dimension ${dim}, time taken: ${avg_ms.format("3.3")} ms\n")


}