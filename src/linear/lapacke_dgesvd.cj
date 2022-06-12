package linear


/* Compute the singular value decomposition (SVD) of a real M-by-N
   matrix A.
*/
foreign func LAPACKE_dgesvd(
    matrix_layout: IntNative,   // row or column major
    jobu: UInt8,           // computing all or part of U ('a' for all)
    jobvt: UInt8,          // computing all or part of transpose(V) ('a' for all)
    m: IntNative,          // number of rows in A
    n: IntNative,          // number of columns in A
    a: CPointer<Float64>,  // the m-by-n matrix.
    lda: IntNative,        // leading dimension of A
    s: CPointer<Float64>,  // output - singular values
    u: CPointer<Float64>,  // output - matrix U
    ldu: IntNative,        // leading dimension of U
    vt: CPointer<Float64>, // output - matrix transpose(V)
    ldvt: IntNative,       // leading dimension of transpose(V)
    superb: CPointer<Float64>):
    Int64

/* High-level function. Given input matrix A, return the tuple
   (U, S, transpose(V)).
*/
public func cj_dgesvd(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let jobu: Char = 'a'
    let jobvt: Char = 'a'
    let cjobu: UInt32 = ord(jobu)
    let cjobvt: UInt32 = ord(jobvt)
    var acopy = a.copy()
    let m = acopy.getRows()
    let n = acopy.getCols()
    let lda: Int64 = m
    var s = Vector<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = Matrix<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = Matrix<Float64>(ldvt,n)
    var superb = Vector<Float64>(min(m,n))
    let info = unsafe {
        LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m),
            IntNative(n), acopy.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr,
            IntNative(ldvt), superb.ptr)
    }
    return (u, s, vt)
}

public func pinv(a: Matrix<Float64>) {
    var (u, s, vt) = cj_dgesvd(a)
    let trow = u.getCols()
    let tcol = vt.getRows()
    var t = Matrix<Float64>.zeros(trow, tcol)
    for (i in 0..trow) {
        for (j in 0..tcol) {
            if(i==j) {
                t[(i,j)] = 1.0 / s[i]
            }
        }
    }
    let v = vt.transpose()
    let tTrans = t.transpose()
    let uTrans = u.transpose()
    let pinva = cj_dgemm(cj_dgemm(v, tTrans), uTrans)
    return pinva
}

public func pinv2(a: Matrix<Float64>) {
    return pinv(a)
}

public func testPinv() {
    print("    - testPinv\n")
    var a = Matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )
    let pinva = pinv(a)
    let a2 = cj_dgemm(cj_dgemm(a, pinva), a)
    assertApproxEqual(a, a2, atol:1e-6)
    
}

/* Test low-level function */
public func testDgesvd() {
    print("    - testDgesvd\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a = Matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )
    let jobu: Char = 'a'
    let jobvt: Char = 'a'
    let cjobu: UInt32 = ord(jobu)
    let cjobvt: UInt32 = ord(jobvt)
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    var s = Vector<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = Matrix<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = Matrix<Float64>(ldvt,n)
    var superb = Vector<Float64>(min(m,n))
    let info = unsafe { LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m), 
                        IntNative(n), a.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr, IntNative(ldvt), superb.ptr) }

    var expected_u = Matrix<Float64>(
        [[-0.386318, -0.922366],
         [-0.922366, 0.386318]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)

    var expected_s = Vector<Float64>(
        [9.508032, 0.772870]
    )
    assertApproxEqual(s, expected_s, atol:1e-6)

    var expected_vt = Matrix<Float64>(
        [[-0.428667, -0.566307, -0.703947],
         [0.805964, 0.112382, -0.581199],
         [0.408248, -0.816497, 0.408248]]
    )
    assertApproxEqual(vt, expected_vt, atol:1e-6)
}

/* Test high-level function */
public func testSvd() {
    print("    - testSvd\n")
    var a = Matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )

    var (u, s, vt) = unsafe { cj_dgesvd(a) }

    var expected_u = Matrix<Float64>(
        [[-0.386318, -0.922366],
         [-0.922366, 0.386318]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)

    var expected_s = Vector<Float64>(
        [9.508032, 0.772870]
    )
    assertApproxEqual(s, expected_s, atol:1e-6)

    var expected_vt = Matrix<Float64>(
        [[-0.428667, -0.566307, -0.703947],
         [0.805964, 0.112382, -0.581199],
         [0.408248, -0.816497, 0.408248]]
    )
    assertApproxEqual(vt, expected_vt, atol:1e-6)
}