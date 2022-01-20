package linear

import utils.assertEqual

/* a and ipvt are pointers to Float64 and Int64, respectively. */
foreign func dgefa(a: Int64, lda: IntNative, n: IntNative, ipvt: Int64): Int64

/* a and b are pointers to Float64, ipvt is a pointer to Int64. */
foreign func dgesl(a: Int64, lda: IntNative, n: IntNative, ipvt: Int64, b: Int64, job: IntNative): Unit

external func dgefa(a: Tensor<Float64>, ipvt: Tensor<Int64>): Int64 {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dgefa: input should be a matrix.")
    }
    let lda = a.getRows()
    let n = a.getCols()
    
    let info = unsafe { dgefa(a.ptr, IntNative(lda), IntNative(n), ipvt.ptr) }
    return info
}

external func dgesl(a: Tensor<Float64>, b: Tensor<Float64>, ipvt: Tensor<Int64>, job: Int64): Unit {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dgesl: input a should be a matrix.")
    }
    if (!b.isVector()) {
        throw IllegalArgumentException("dgesl: input b should be a vector.")
    }
    let lda = a.getRows()
    let n = a.getCols()

    unsafe { dgesl(a.ptr, IntNative(lda), IntNative(n), ipvt.ptr, b.ptr, IntNative(job)) }
} 

external func testDgesl() {
    print("    - testDgesl\n")
    
    let N: Int64 = 3
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0],
         [7.0, 8.0, 0.0]]
    )

    var b: Tensor<Float64> = Tensor.fromList(
        [6.0, 15.0, 15.0]
    )

    var ipvt = Tensor<Int64>(N, { i => Int64(0) })

    /* Factor the matrix. */
    let info = dgefa(a, ipvt)
    assertEqual(info, 0)

    /* Solve the system. */
    let job: Int64 = 0
    dgesl(a, b, ipvt, job)

    var expected: Tensor<Float64> = Tensor.fromList([1.0, 1.0, 1.0])
    assertApproxEqual(b, expected)
}

external func testDgeslLarge() {
    let m = Random()
    m.setSeed(2)

    print("Solution of linear systems\n")
    let dims = [100, 200, 300, 400, 500]
    let job: Int64 = 0
    let repeat = 100
    var total_ms = 0.0
    for (dim in dims) {
        for (i in 0..repeat) {
            let a = randn(m, dim, dim, 0.0, 1.0)
            let b = randn(m, dim, 0.0, 1.0)
            var ipvt = Tensor<Int64>(dim, { i => Int64(0) })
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
