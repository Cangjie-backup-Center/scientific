package linear

import utils.assertEqual

/*
 *  DPODI computes the determinant and inverse of a certain matrix.
 *  The matrix is real symmetric positive definite.
 */

foreign func dpofa(
    a: CPointer<Float64>,
    lda: IntNative,
    n: IntNative): Int64

/* a and det are pointers to Float64. */
foreign func dpodi(
    a: CPointer<Float64>,
    lda: IntNative,
    n: IntNative,
    det: CPointer<Float64>,
    job: IntNative): Unit

public func dpofa(a: Matrix<Float64>): Int64 {
    let lda = a.getRows()
    let n = a.getCols()
    let info = unsafe { dpofa(a.ptr, IntNative(lda), IntNative(n)) }
    return info
}

public func dpodi(a: Matrix<Float64>, det: Vector<Float64>, job: Int64): Unit {
    let lda = a.getRows()
    let n = a.getCols()
    unsafe { dpodi(a.ptr, IntNative(lda), IntNative(n), det.ptr, IntNative(job)) }
}


public func testDpodi() {
    print("    - testDpodi\n")
    
    let N: Int64 = 5
    let LDA: Int64 = N

    var a = Matrix<Float64>(LDA, N)
    var det = Vector<Float64>(N, { i => Float64(0.0) })

    /* Set the matrix A. */
    for (i in 0..N) {
        a[(i,i)] = 2.0
        if (1 < i) {
            a[(i,i-1)] = -1.0
        }
        if (i < N) {
            a[(i,i+1)] = -1.0
        }
    }

    /* Factor the matrix. */
    let info = dpofa(a)
    assertEqual(info, 0)

    /* Invert the matrix. */
    let job: Int64 = 11
    dpodi(a, det, job)

    /* Compare the results. */
    assertApproxEqual(det[0], 6.0)
    assertApproxEqual(det[1], 0.0)
    
    var expected_first_row = Vector<Float64>.fromList(
        [0.833333, 0.666667, 0.500000, 0.333333, 0.166667]
    )
    for (i in 0..N) {
        assertApproxEqual(a[(0,i)], expected_first_row[i], atol:1e-6)
    }
}
