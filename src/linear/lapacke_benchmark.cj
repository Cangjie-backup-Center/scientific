package linear
from std import format.*


public func dgesvPerformance() {

    let m = Random()
    m.setSeed(2)

    print("Testing performance of dgesv:\n")
    let dims = [500, 1000, 1500, 2000]
    for (dim in dims) {
        var total_ms = 0.0
        let LAPACK_COL_MAJOR: Int64 = 102
        let lda = dim
        let ldb = dim
        let nrhs: Int64 = 1

        let A: Matrix<Float64> = randn(m, dim, dim, 0.0, 1.0)
        let B: Vector<Float64> = randn(m, dim, 0.0, 1.0)

        var IPIV = Vector<Int64>(dim, { i => Int64(0) })
        let start = Time.now()
        let info = LAPACKE_dgesv(LAPACK_COL_MAJOR, dim, nrhs, A.ptr, lda, IPIV.ptr, B.ptr, ldb)
        assertEqual(info, 0)
        let exectime = Time.since(start)
        total_ms += Float64(exectime.microseconds()) / 1000.0
        print("Dimension ${dim}, time taken: ${total_ms.format("3.3")} ms\n")
    }
}


public func invPerformance() {

    let m = Random()
    m.setSeed(2)
    print("Testing performance of inv:\n")
    let dims = [500, 1000, 1500, 2000]
    for (dim in dims) {
        var total_ms = 0.0
        let A = randn(m, dim, dim, 0.0, 1.0)
        let start = Time.now()
        var invA = cj_inv(A)
        //var invA = matInv(A)
        let exectime = Time.since(start)
        total_ms += Float64(exectime.microseconds()) / 1000.0
        print("Dimension ${dim}, time taken: ${total_ms.format("3.3")} ms\n")
    }
}