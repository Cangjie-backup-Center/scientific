package linear

import utils.assertEqual

/* a, z, c, s are pointers to Float64. */
foreign func dchex(a: Int64, ldr: IntNative, p: IntNative, k: IntNative, l: IntNative,
                   z: Int64, ldz: IntNative, nz: IntNative, c: Int64, 
                   s: Int64, job: IntNative): IntNative

external func dchex(a: Tensor<Float64>, k: Int64, l: Int64, job: Int64): Unit {
    if (!a.isMatrix()) {
        throw IllegalArgumentException("dchdc: input should be a matrix.")
    }
    let ldr = a.getRows()
    let p = a.getCols()
    let ldz = p
    let nz = 1
    var z = Tensor<Float64>(p, { i => Float64(i+1) })
    let c = Tensor<Float64>(p, { i => Float64(0.0) })
    let s = Tensor<Float64>(p, { i => Float64(0.0) })
    unsafe { dchex(a.ptr, IntNative(ldr), IntNative(p), IntNative(k), IntNative(l), z.ptr,
                   IntNative(ldz), IntNative(nz), c.ptr, s.ptr, IntNative(job)) }
}

external func testDchex() {
    print("testDchex\n")
    let N: Int64 = 5
    let NZ: Int64 = 1
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[ 2.0, -1.0,  0.0,  0.0,  0.0],
        [-1.0,  2.0, -1.0,  0.0,  0.0],
        [ 0.0, -1.0,  2.0, -1.0,  0.0],
        [ 0.0,  0.0, -1.0,  2.0, -1.0],
        [ 0.0,  0.0,  0.0, -1.0,  2.0]]
    )

    let k: Int64 = 1
    let l: Int64 = 3
    var z = FloatVector(N)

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

    let expected_factor: Tensor<Float64> = Tensor.fromMatrix(
        [[1.414214, -0.707107, 0.000000, 0.000000, 0.000000],
         [0.000000, 1.224745, -0.816497, 0.000000, 0.000000],
         [0.000000, 0.000000, 1.154701, -0.866025, 0.000000],
         [0.000000, 0.000000, 0.000000, 1.118034, -0.894427],
         [0.000000, 0.000000, 0.000000, 0.000000, 1.095445]]
    )
    assertApproxEqual(a, expected_factor, atol:1e-6)

    a = a.transpose()
    /* Right circular shift columns L through K. */
    var job: Int64 = 1
    dchex(a, k, l, job)

    /* Left circular shift columns K+1 through L. */
    job = 2
    dchex(a, k+1, l, job)
    a = a.transpose()

    let expected_shift: Tensor<Float64> = Tensor.fromMatrix(
        [[1.414214, -0.707107, 0.000000, -0.707107, 0.000000],
         [0.000000, -1.224745, 0.816497, 0.408248, -0.000000],
         [0.000000, 0.000000, 1.154701, -0.288675, 0.000000],
         [0.000000, 0.000000, 0.000000, 1.118034, -0.894427],
         [0.000000, 0.000000, 0.000000, 0.000000, 1.095445]]
    )
    assertApproxEqual(a, expected_shift, atol:1e-6)

    let b = a.transpose()
    let c = matprod(b, a)

    var expected_prod: Tensor<Float64> = Tensor.fromMatrix(
        [[ 2.0, -1.0,  0.0, -1.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0,  0.0],
         [ 0.0, -1.0,  2.0,  0.0,  0.0],
         [-1.0,  0.0,  0.0,  2.0, -1.0],
         [ 0.0,  0.0,  0.0, -1.0,  2.0]]
    )

    assertApproxEqual(c, expected_prod, atol:1e-6)
}
