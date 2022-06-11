package linear


foreign func LAPACKE_dgbsv(
    matrix_layout: IntNative, n: IntNative, kl: IntNative, ku: IntNative,
    nrhs: IntNative, ab: CPointer<Float64>, ldab: IntNative,
    ipiv: CPointer<Int64>, b: CPointer<Float64>, ldb: IntNative): Int64

public func solve_banded(kl: Int64, ku: Int64, ab: Matrix<Float64>, b: Matrix<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let N: Int64 = ab.getRows()
    let nrhs: Int64 = b.getRows()
    let ldab: Int64 = 2 * kl + ku + 1
    let ldb = N
    var ipiv = Vector<Int64>.zeros(N)
    let abcopy = ab.copy()
    let bcopy = b.copy()
    let info = unsafe{ LAPACKE_dgbsv(IntNative(LAPACK_COL_MAJOR), IntNative(N), 
                        IntNative(kl), IntNative(ku), IntNative(nrhs), abcopy.ptr, 
                        IntNative(ldab), ipiv.ptr, bcopy.ptr, IntNative(ldb)) }
    return bcopy
}

public func testSolveBanded() {
    print("    - testSolveBanded\n")
    var ab = Matrix<Float64>(
        [[0.0, 0.0, 0.0, 0.0, 0.0],
         [0.0, 0.0, -1.0, -1.0, -1.0],
         [0.0, 2.0, 2.0, 2.0, 2.0],
         [5.0, 4.0, 3.0, 2.0, 1.0],
         [1.0, 1.0, 1.0, 1.0, 0.0]]
    )
    var b = Matrix<Float64>(
        [[0.0, 1.0, 2.0, 2.0, 3.0]]
    )
    let x = solve_banded(1, 2, ab, b)
    // for (i in 0..5) {
    //     for (j in 0..5) {
    //         print("${ab[(i,j)]} ")
    //     }
    //     print("\n")
    // }
    // for (i in 0..5) {
    //     print("${b[i]} ")
    // }
    //     for (i in 0..5) {
    //     print("${x[i]} ")
    // }
    let expected_x = Matrix<Float64>(
        [[-2.372881, 3.932203, -4.000000, 4.355932, -1.355932]]
    )
    assertApproxEqual(x, expected_x, atol:1e-6)
}
public func testDgbsv() {
    print("    - testDgbsv\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var A = Matrix<Float64>(
        [[5.0, 2.0, -1.0, 0.0, 0.0],
         [1.0, 4.0, 2.0, -1.0, 0.0],
         [0.0, 1.0, 3.0, 2.0, -1.0],
         [0.0, 0.0, 1.0, 2.0, 2.0],
         [0.0, 0.0, 0.0, 1.0, 1.0]]
    )

    var AB = Matrix<Float64>(
        [[0.0, 0.0, 0.0, 0.0, 0.0],
         [0.0, 0.0, -1.0, -1.0, -1.0],
         [0.0, 2.0, 2.0, 2.0, 2.0],
         [5.0, 4.0, 3.0, 2.0, 1.0],
         [1.0, 1.0, 1.0, 1.0, 0.0]]
    )
    var B = Matrix<Float64>(
        [[0.0, 1.0, 2.0, 2.0, 3.0]]
    )
    
    let kl: Int64 = 1
    let ku: Int64 = 2
    let N: Int64 = 5
    var ipiv = Vector<Int64>.zeros(N)
    let nrhs: Int64 = 1
    let ldab: Int64 = 2 * kl + ku + 1
    let ldb = N
    let info = unsafe{ LAPACKE_dgbsv(IntNative(LAPACK_COL_MAJOR), IntNative(N), 
                        IntNative(kl), IntNative(ku), IntNative(nrhs), AB.ptr, 
                        IntNative(ldab), ipiv.ptr, B.ptr, IntNative(ldb)) }
    
    assertEqual(info, 0)
}