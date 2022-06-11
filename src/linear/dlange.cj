package linear


foreign func LAPACKE_dlange(
    matrix_layout: IntNative, norm: UInt8, m: IntNative, n: IntNative,
    a: CPointer<Float64>, lda: IntNative): Float64

foreign func LAPACKE_dlange_work(
    matrix_layout: IntNative, norm: UInt8, m: IntNative, n: IntNative,
    a: CPointer<Float64>, lda: IntNative, work: CPointer<Float64>): Float64

public func norm(a: Matrix<Float64>, norm: Char) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let cnorm: UInt32 = ord(norm)
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var work = Vector<Float64>.zeros(m)
    let DLANGE = unsafe{ LAPACKE_dlange(IntNative(LAPACK_COL_MAJOR), UInt8(cnorm),
                         IntNative(m), IntNative(n), a.ptr, IntNative(lda)) }
    return DLANGE

}

public func testLapackNorm() {
    print("    - testNorm\n")
    var a = Matrix<Float64>(
        [[-4.0, -3.0, -2.0],
         [-1.0, 0.0, 1.0],
         [2.0, 3.0, 4.0]]
    )
    let frobenius_norm = norm(a, 'F')
    let infinity_norm = norm(a, 'I')
    let one_norm = norm(a, '1')
    let max_norm = norm(a, 'M')

    let expected_frobenius_norm = 7.745967
    let expected_infinity_norm = 9.0
    let expected_one_norm = 7.0
    let expected_max_norm = 4.0
    assertApproxEqual(frobenius_norm, expected_frobenius_norm, atol:1e-6)
    assertApproxEqual(infinity_norm, expected_infinity_norm, atol:1e-6)
    assertApproxEqual(one_norm, expected_one_norm, atol:1e-6)
    assertApproxEqual(max_norm, expected_max_norm, atol:1e-6)
}

public func testDlange() {
    print("    - testDlange\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a = Matrix<Float64>(
        [[-4.0, -3.0, -2.0],
         [-1.0, 0.0, 1.0],
         [2.0, 3.0, 4.0]]
    )
    let norm: Char = 'F'
    let cnorm: UInt32 = ord(norm)
    let m = a.getRows()
    let n = a.getCols()
    let lda = m
    var work = Vector<Float64>.zeros(m)
    let frobenius_norm = unsafe{ LAPACKE_dlange(IntNative(LAPACK_COL_MAJOR), UInt8(cnorm),
                         IntNative(m), IntNative(n), a.ptr, IntNative(lda)) }
    let expected_frobenius_norm = 7.745967
    assertApproxEqual(frobenius_norm, expected_frobenius_norm, atol:1e-6)
}