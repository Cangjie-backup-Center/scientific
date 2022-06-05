package linear

foreign func LAPACKE_dgetri(
    matrix_layout: IntNative,
    n: IntNative,
    a: CPointer<Float64>,
    lda: IntNative,
    ipiv: CPointer<Int32>): Int64

public func cj_inv(a: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = max(1,n)
    let minmn = min(m,n)
    var ipiv = Vector<Int32>(minmn)
    var repA = a.copy()
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        repA.ptr, IntNative(lda), ipiv.ptr) }
    let info2 = unsafe { LAPACKE_dgetri(IntNative(LAPACK_COL_MAJOR),  IntNative(n), 
                        repA.ptr, IntNative(lda), ipiv.ptr) }
    return repA
}

public func testInv() {
    print("    - testInv\n")
    var a: Matrix<Float64> = Matrix.fromMatrix(
        [[1.80,  2.88, 2.05, -0.89],
         [5.25, -2.95, -0.95, -3.80],
         [1.58, -2.69, -2.90, -1.04],
         [-1.11, -0.66, -0.59, 0.80]]
    )
    var inva = cj_inv(a)
    var result = cj_dgemm(a, inva)
    var expected_result: Matrix<Float64> = Matrix.fromMatrix(
        [[1.0, 0.0, 0.0, 0.0],
         [0.0, 1.0, 0.0, 0.0],
         [0.0, 0.0, 1.0, 0.0],
         [0.0, 0.0, 0.0, 1.0]]
    )
    assertApproxEqual(result, expected_result, atol:1e-6)

}

public func testDgetri() {
    print("    - testDgetrf\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a: Matrix<Float64> = Matrix.fromMatrix(
        [[1.80,  2.88, 2.05, -0.89],
         [5.25, -2.95, -0.95, -3.80],
         [1.58, -2.69, -2.90, -1.04],
         [-1.11, -0.66, -0.59, 0.80]]
    )
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = max(1,n)
    let minmn = min(m,n)
    var ipiv = Vector<Int32>(minmn)
    let info = unsafe { LAPACKE_dgetrf(IntNative(LAPACK_COL_MAJOR), IntNative(m), IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    let info2 = unsafe { LAPACKE_dgetri(IntNative(LAPACK_COL_MAJOR),  IntNative(n), 
                        a.ptr, IntNative(lda), ipiv.ptr) }
    
    var expected_inva: Matrix<Float64> = Matrix.fromMatrix(
        [[1.771998, 0.575691, 0.084325, 4.815502],
         [-0.117466, -0.445615, 0.411363, -1.712581],
         [0.179856, 0.452662, -0.667565, 1.482400],
         [2.494382, 0.764977, -0.035954, 7.611900]]
    )
    assertApproxEqual(a, expected_inva, atol:1e-6)
}