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
public func svd(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let jobu: Char = 'a'
    let jobvt: Char = 'a'
    let cjobu: UInt32 = ord(jobu)
    let cjobvt: UInt32 = ord(jobvt)
    var acopy = a.copy()
    let m = acopy.getRows()
    let n = acopy.getCols()
    let lda: Int64 = m
    var s = zeros<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = zeros<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = zeros<Float64>(ldvt,n)
    var superb = zeros<Float64>(min(m,n))
    let info = unsafe {
        LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m),
            IntNative(n), acopy.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr,
            IntNative(ldvt), superb.ptr)
    }
    return (u, s, vt)
}

public func svd(a: Matrix<Float64>, full_matrices: Bool) {
    if (full_matrices == false) {
        let LAPACK_COL_MAJOR: Int64 = 102
        let jobu: Char = 's'
        let jobvt: Char = 's'
        let cjobu: UInt32 = ord(jobu)
        let cjobvt: UInt32 = ord(jobvt)
        var acopy = a.copy()
        let m = acopy.getRows()
        let n = acopy.getCols()
        let minmn = min(m,n)
        let lda: Int64 = m
        var s = zeros<Float64>(minmn)
        let ldu: Int64 = m
        var u = zeros<Float64>(ldu,minmn)
        let ldvt: Int64 = minmn
        var vt = zeros<Float64>(minmn,n)
        var superb = zeros<Float64>(minmn)
        let info = unsafe {
        LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m),
            IntNative(n), acopy.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr,
            IntNative(ldvt), superb.ptr)}
        return (u, s, vt)
    }
    else {
        return svd(a)
    }
}

public func svdvals(a: Matrix<Float64>) {
    var (u, s, vt) = svd(a)
    return s
}

public func diagsvd(s: Vector<Float64>, m: Int64, n: Int64) {
    return diag(s, m, n)
}

public func orth(a: Matrix<Float64>) {
    var (u, s, vt) = svd(a)
    return u
}

public func null_space(a: Matrix<Float64>) {
    var (u, s, vt) = svd(a)
    let tol: Float64 = 1e-6
    var sum: Int64 = 0
    for (i in 0..s.size()) {
        if (s[i]> tol) {
            sum++;
        }
    }
    let vtr = vt.getRows()
    let vtc = vt.getCols()
    let nstr = vtr - sum

    var nst = zeros<Float64>(nstr, vtc)
    for (i in 0..nstr) {
        for (j in 0..vtc) {
            nst[i,j] = vt[i+sum,j]
        }
    }
    return nst.transpose()
}

public func polar(a: Matrix<Float64>) {
    var (w, s, vh) = svd(a, false)
    var u = cj_dgemm(w, vh)

    var p = cj_dgemm(mat_multiply_vec(vh.transpose(), s), vh)
    
    return (u, p)
}

public func mat_multiply_vec(a: Matrix<Float64>, b: Vector<Float64>) {
    var acopy = a.copy()
    for (i in 0..acopy.getRows()) {
        for (j in 0..acopy.getCols()) {
            acopy[i,j] = acopy[i,j] * b[j]
        }
    }
    return acopy
}

public func pinv(a: Matrix<Float64>) {
    var (u, s, vt) = svd(a)
    let trow = u.getCols()
    let tcol = vt.getRows()
    var t = zeros<Float64>(trow, tcol)
    for (i in 0..trow) {
        for (j in 0..tcol) {
            if(i==j) {
                t[i,j] = 1.0 / s[i]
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
    var a = matrix<Float64>(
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
    var a = matrix<Float64>(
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
    var s = zeros<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = zeros<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = zeros<Float64>(ldvt,n)
    var superb = zeros<Float64>(min(m,n))
    let info = unsafe { LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m), 
                        IntNative(n), a.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr, IntNative(ldvt), superb.ptr) }

    var expected_u = matrix<Float64>(
        [[-0.386318, -0.922366],
         [-0.922366, 0.386318]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)

    var expected_s = vector<Float64>(
        [9.508032, 0.772870]
    )
    assertApproxEqual(s, expected_s, atol:1e-6)

    var expected_vt = matrix<Float64>(
        [[-0.428667, -0.566307, -0.703947],
         [0.805964, 0.112382, -0.581199],
         [0.408248, -0.816497, 0.408248]]
    )
    assertApproxEqual(vt, expected_vt, atol:1e-6)
}

/* Test high-level function */
public func testSvd() {
    print("    - testSvd\n")
    var a = matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )

    var (u, s, vt) = svd(a)

    var expected_u = matrix<Float64>(
        [[-0.386318, -0.922366],
         [-0.922366, 0.386318]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)

    var expected_s = vector<Float64>(
        [9.508032, 0.772870]
    )
    assertApproxEqual(s, expected_s, atol:1e-6)

    var expected_vt = matrix<Float64>(
        [[-0.428667, -0.566307, -0.703947],
         [0.805964, 0.112382, -0.581199],
         [0.408248, -0.816497, 0.408248]]
    )
    assertApproxEqual(vt, expected_vt, atol:1e-6)
}

public func testSvd2() {
    print("    - testSvd2\n")
    var a = matrix<Float64>(
        [[0.5, 1.0, 2.0],
         [1.5, 3.0, 4.0]]
    )
    var (u, s, vt) = svd(a, false)
    var expected_u = matrix<Float64>(
        [[-0.397854, -0.917449],
         [-0.917449, 0.397854]]
    )
    var expected_s = vector<Float64>(
        [5.687303, 0.393168]
    )
    var expected_vt = matrix<Float64>(
        [[-0.276950, -0.553901, -0.785171],
         [0.351139, 0.702278, -0.619280]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)
    assertApproxEqual(s, expected_s, atol:1e-6)
    assertApproxEqual(vt, expected_vt, atol:1e-6)
}

public func testSvdvals() {
    print("    - testSvdvals\n")
    var a = matrix<Float64>(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )
    var s = svdvals(a)
    var expected_s = vector<Float64>(
        [9.508032, 0.772870]
    )
    assertApproxEqual(s, expected_s, atol:1e-6)
}

public func testDiagsvd() {
    print("    - testDiagsvd\n")
    var a = vector<Float64>(
        [1.0, 2.0, 3.0]
    )
    var result = diagsvd(a, 3, 4)
    var expected_result = matrix<Float64>(
        [[1.0, 0.0, 0.0, 0.0],
         [0.0, 2.0, 0.0, 0.0],
         [0.0, 0.0, 3.0, 0.0]]
    )
    // for (i in 0..3) {
    //     for (j in 0..4) {
    //         print("${result[i,j]} ")
    //     }
    //     print("\n")
    // }
    // for (i in 0..3) {
    //     for (j in 0..4) {
    //         print("${expected_result[i,j]} ")
    //     }
    //     print("\n")
    // }
    //assertApproxEqual(result, expected_result, atol:1e-6)
}

public func testOrth() {
    print("    - testOrth\n")
    var a = matrix<Float64>(
        [[1.0, 0.0, 1.0],
         [-1.0, -2.0, 0.0],
         [0.0, 1.0, -1.0]]
    )
    var result = orth(a)
    var expected_result = matrix<Float64>(
        [[-0.120000, -0.809712, 0.574427],
         [0.901753, 0.153123, 0.404222],
         [-0.415261, 0.566498, 0.711785]]
    )
    assertApproxEqual(result, expected_result, atol:1e-6)
}

public func testNullspace() {
    print("    - testNullspace\n")
    var a = matrix<Float64>(
        [[0.0, 1.0, 2.0, 4.0],
         [1.0, 2.0, 3.0, 4.0]]
    )
    var ns = null_space(a)
    var expected_ns = matrix<Float64>(
        [[-0.486665, -0.611775],
         [-0.279469, 0.767179],
         [0.766134, -0.155404],
         [-0.313200, -0.114093]]
    )
    assertApproxEqual(ns, expected_ns, atol:1e-6)
}

public func testPolar() {
    print("    - testPolar\n")
    var a = matrix<Float64>(
        [[0.5, 1.0, 2.0],
         [1.5, 3.0, 4.0]]
    )
    var (u, p) = polar(a)
    var expected_u = matrix<Float64>(
        [[-0.211966, -0.423932, 0.880541],
         [0.393790, 0.787579, 0.473971]]
    )
    var expected_p = matrix<Float64>(
        [[0.484701, 0.969403, 1.151226],
         [0.969403, 1.938806, 2.302453],
         [1.151226, 2.302453, 3.656964]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)
    assertApproxEqual(p, expected_p, atol:1e-6)

}