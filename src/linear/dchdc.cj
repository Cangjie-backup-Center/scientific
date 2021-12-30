package linear

import utils.assertEqual

/* a, work, ivpt are pointers to Float64, Float64, Int64, respectively. */
foreign func dchdc(a: Int64, lda: IntNative, p: IntNative,
                   work: Int64, ipvt: Int64, job: IntNative): Int64

external func dchdc(a: Tensor<Float64>): Int64 {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dchdc: input should be a matrix.")
    }
    let lda = a.getRows()
    let p = a.getCols()
    let work = Tensor<Float64>(p, { i => Float64(0.0) })
    let ipvt = Tensor<Int64>(p, { i => Int64(0) })
    let job: Int64 = 0
    let info = unsafe { dchdc(a.ptr, IntNative(lda), IntNative(p), work.ptr, ipvt.ptr, IntNative(job)) }
    return info
}


external func testDchdc() {
    print("testDchdc\n")
    let N: Int64 = 4
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[ 2.0, -1.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0, -1.0,  2.0]]
    )
    var original = a.copy()

    /* Decompose the matrix. */
    let info = dchdc(a)
    assertEqual(info, N)

    a = a.transpose()

    /* Zero out the lower diagonal. */
    for (i in 1..N) {
        for (j in 0..i) {
            a[(i,j)] = 0.0
        }
    }

    /* Check the factorization. */
    let expected_factor: Tensor<Float64> = Tensor.fromMatrix(
        [[1.414214, -0.707107,       0.0,       0.0],
         [     0.0,  1.224745, -0.816497,       0.0],
         [     0.0,       0.0,  1.154701, -0.866025],
         [     0.0,       0.0,       0.0,  1.118034]]
    )
    assertApproxEqual(a, expected_factor, atol:1e-6)

    /* Check the product. */
    let b = a.transpose()
    let c = matprod(b, a)
    assertApproxEqual(c, original, atol:1e-6)
}
