package linear


foreign func LAPACKE_dgesv(
    matrix_layout: IntNative, n: IntNative, nrhs: IntNative,
    a: CPointer<Float64>, lda: IntNative,
    ipiv: CPointer<Int64>, b: CPointer<Float64>, ldb: IntNative): Int64


public func LAPACKE_dgesv(
    matrix_layout: Int64, n: Int64, nrhs: Int64,
    a: CPointer<Float64>, lda: Int64,
    ipiv: CPointer<Int64>, b: CPointer<Float64>, ldb: Int64): Int64 {
    
    let info = unsafe { LAPACKE_dgesv(IntNative(matrix_layout), IntNative(n), IntNative(nrhs), a,
                        IntNative(lda), ipiv, b, IntNative(ldb)) }
    return info

}


public func testDgesv() {
    print("    - testDgesv\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    let N: Int64 = 3
    let lda = N
    let ldb = N
    let nrhs: Int64 = 1
    var A: Matrix<Float64> = Matrix<Float64>.fromMatrix(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0],
         [7.0, 8.0, 0.0]]
    )
    var B: Vector<Float64> = Vector<Float64>.fromList(
        [6.0, 15.0, 15.0]
    )
    var IPIV = Vector<Int64>(N, { i => Int64(0) })
    let info = LAPACKE_dgesv(LAPACK_COL_MAJOR, N, nrhs, A.ptr, lda, IPIV.ptr, B.ptr, ldb)
    assertEqual(info, 0)
    
    var expected: Vector<Float64> = Vector.fromList(
        [1.0, 1.0, 1.0]
    )
    assertApproxEqual(B, expected)
}
