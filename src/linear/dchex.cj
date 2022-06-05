package linear

import utils.assertEqual

foreign func dchex(
    a: CPointer<Float64>,
    ldr: IntNative,
    p: IntNative,
    k: IntNative,
    l: IntNative,
    z: CPointer<Float64>,
    ldz: IntNative,
    nz: IntNative,
    c: CPointer<Float64>,
    s: CPointer<Float64>,
    job: IntNative): IntNative

public func dchex(a: Matrix<Float64>, k: Int64, l: Int64, job: Int64): Unit {
    let ldr = a.getRows()
    let p = a.getCols()
    let ldz = p
    let nz = 1
    var z = Vector<Float64>(p, { i => Float64(i+1) })
    let c = Vector<Float64>(p, { i => Float64(0.0) })
    let s = Vector<Float64>(p, { i => Float64(0.0) })
    unsafe { dchex(a.ptr, IntNative(ldr), IntNative(p), IntNative(k), IntNative(l), z.ptr,
                   IntNative(ldz), IntNative(nz), c.ptr, s.ptr, IntNative(job)) }
}

public func testDchex() {
    print("    - testDchex\n")
    let N: Int64 = 5
    let NZ: Int64 = 1
    var a = Matrix<Float64>.fromMatrix(
        [[ 2.0, -1.0,  0.0,  0.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0,  0.0],
         [ 0.0, -1.0,  2.0, -1.0,  0.0],
         [ 0.0,  0.0, -1.0,  2.0, -1.0],
         [ 0.0,  0.0,  0.0, -1.0,  2.0]]
    )

    let k: Int64 = 1
    let l: Int64 = 3

    /* Decompose the matrix. */
    let info = dchdc(a)
    assertEqual(info, N)

    /* Zero out the lower diagonal. */
    for (i in 1..N) {
        for (j in 0..i) {
            a[(i,j)] = 0.0
        }
    }

    let expected_factor = Matrix<Float64>.fromMatrix(
        [[1.414214, -0.707107,       0.0,       0.0,       0.0],
         [     0.0,  1.224745, -0.816497,       0.0,       0.0],
         [     0.0,       0.0,  1.154701, -0.866025,       0.0],
         [     0.0,       0.0,       0.0,  1.118034, -0.894427],
         [     0.0,       0.0,       0.0,       0.0,  1.095445]]
    )
    assertApproxEqual(a, expected_factor, atol:1e-6)

    /* Right circular shift columns L through K. */
    var job: Int64 = 1
    dchex(a, k, l, job)

    /* Left circular shift columns K+1 through L. */
    job = 2
    dchex(a, k+1, l, job)

    let expected_shift = Matrix<Float64>.fromMatrix(
        [[1.414214, -0.707107,      0.0, -0.707107,       0.0],
         [     0.0, -1.224745, 0.816497,  0.408248,       0.0],
         [     0.0,       0.0, 1.154701, -0.288675,       0.0],
         [     0.0,       0.0,      0.0,  1.118034, -0.894427],
         [     0.0,       0.0,      0.0,       0.0,  1.095445]]
    )
    assertApproxEqual(a, expected_shift, atol:1e-6)

    let b = a.transpose()
    let c = matprod(b, a)

    var expected_prod = Matrix<Float64>.fromMatrix(
        [[ 2.0, -1.0,  0.0, -1.0,  0.0],
         [-1.0,  2.0, -1.0,  0.0,  0.0],
         [ 0.0, -1.0,  2.0,  0.0,  0.0],
         [-1.0,  0.0,  0.0,  2.0, -1.0],
         [ 0.0,  0.0,  0.0, -1.0,  2.0]]
    )

    assertApproxEqual(c, expected_prod, atol:1e-6)
}
