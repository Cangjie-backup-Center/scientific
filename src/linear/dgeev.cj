package linear


foreign func LAPACKE_dgeev(
    matrix_layout: IntNative, jobvl: UInt8, jobvr: UInt8, n: IntNative, 
    a: CPointer<Float64>, lda: IntNative, wr: CPointer<Float64>, 
    wi: CPointer<Float64>, vl: CPointer<Float64>, ldvl: IntNative,
    vr: CPointer<Float64>, ldvr: IntNative): Int64

public func eig(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let jobvl: Char = 'N'
    let jobvr: Char = 'V'
    let cjobvl: UInt32 = ord(jobvl)
    let cjobvr: UInt32 = ord(jobvr)
    let N: Int64 = a.getCols()
    let lda = N
    let ldvl = N
    let ldvr = N
    var wr = Vector<Float64>.zeros(N)
    var wi = Vector<Float64>.zeros(N)
    var vl = Matrix<Float64>.zeros(ldvl, N)
    var vr = Matrix<Float64>.zeros(ldvl, N)
    let info = unsafe { LAPACKE_dgeev(IntNative(LAPACK_COL_MAJOR), UInt8(cjobvl), UInt8(cjobvr), 
                        IntNative(N), a.ptr, IntNative(lda), wr.ptr, wi.ptr, vl.ptr, IntNative(ldvl), vr.ptr, IntNative(ldvr)) }
    return (wr, wi)
}

public func eigvals(a: Matrix<Float64>) {
    return eig(a)
}

public func testEig() {
    print("    - testEig\n")
    var a = Matrix<Float64>(
        [[1.0, 4.0, 2.0, 4.0],
         [0.25, 1.0, 0.5, 1.0],
         [0.5, 2.0, 1.0, 0.5],
         [0.25, 1.0, 2.0, 1.0]]
    )
    var (wr, wi) = eig(a)
    var expected_wr = Vector<Float64>(
        [4.249226, -0.124613, -0.124613, 0.000000]
    )
    var expected_wi = Vector<Float64>(
        [0.000000, 1.021513, -1.021513, 0.000000]
    )
    assertApproxEqual(wr, expected_wr, atol:1e-6)
    assertApproxEqual(wi, expected_wi, atol:1e-6)
}

public func testDgeev() {
    print("    - testDgeev\n")
    let LAPACK_COL_MAJOR: Int64 = 102

    var a = Matrix<Float64>(
        [[0.0, -1.0],
         [1.0, 0.0]]
    )
    let jobvl: Char = 'N'
    let jobvr: Char = 'V'
    let cjobvl: UInt32 = ord(jobvl)
    let cjobvr: UInt32 = ord(jobvr)
    let N: Int64 = a.getCols()
    let lda = N
    let ldvl = N
    let ldvr = N
    var wr = Vector<Float64>.zeros(N)
    var wi = Vector<Float64>.zeros(N)
    var vl = Matrix<Float64>.zeros(ldvl, N)
    var vr = Matrix<Float64>.zeros(ldvl, N)
    let info = unsafe { LAPACKE_dgeev(IntNative(LAPACK_COL_MAJOR), UInt8(cjobvl), UInt8(cjobvr), 
                        IntNative(N), a.ptr, IntNative(lda), wr.ptr, wi.ptr, vl.ptr, IntNative(ldvl), vr.ptr, IntNative(ldvr)) }
    // print("wr:\n")
    // for (i in 0..N) {
    //     print("${wr[i]} ")
    // }
    // print("wi:\n")
    // for (i in 0..N) {
    //     print("${wi[i]} ")
    // }

    // print("vr:\n")
    // for (i in 0..N) {
    //     for (j in 0..N) {
    //         print("${vr[(i,j)]} ")
    //     }
    //     print("\n")
    // }
    var expected_wr = Vector<Float64>(
        [0.000000, 0.000000]
    )
    var expected_wi = Vector<Float64>(
        [1.000000, -1.000000]
    )
    assertApproxEqual(wr, expected_wr, atol:1e-6)
    assertApproxEqual(wi, expected_wi, atol:1e-6)
}