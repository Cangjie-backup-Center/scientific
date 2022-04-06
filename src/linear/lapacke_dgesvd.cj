 package linear


foreign func LAPACKE_dgesvd(matrix_layout: IntNative, jobu: UInt8, jobvt: UInt8, m: IntNative, n: IntNative, a: Int64, 
                            lda: IntNative, s: Int64, u: Int64, ldu: IntNative, vt: Int64, ldvt: IntNative, 
                            superb: Int64): Int64

// public func cj_dgesvd(matrix_layout: Int64, jobu: UInt8, jobvt: UInt8, m: Int64, n: Int64, a: Int64, lda: Int64, 
//                         s: Int64, u:Int64, ldu: Int64, vt: Int64, ldvt: Int64, superb: Int64): Int64 {

//     // let cjobu: UInt32 = ord(jobu)
//     // let cjobvt: UInt32 = ord(jobvt)
//     let info = unsafe { LAPACKE_dgesvd(IntNative(matrix_layout), UInt8(jobu), UInt8(jobvt), IntNative(m), IntNative(n),
//                         a, IntNative(lda), s, u, IntNative(ldu), vt, IntNative(ldvt), superb) }
//     return info
// }

public func cj_dgesvd(a: Tensor<Float64>) {
    let LAPACK_COL_MAJOR: Int64 = 102
    let jobu: Char = 'a'
    let jobvt: Char = 'a'
    let cjobu: UInt32 = ord(jobu)
    let cjobvt: UInt32 = ord(jobvt)
    let m = a.getRows()
    let n = a.getCols()
    let lda: Int64 = m
    var s = Tensor<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = Tensor<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = Tensor<Float64>(ldvt,n)
    var superb = Tensor<Float64>(min(m,n))
    // let cjobu: UInt32 = ord(jobu)
    // let cjobvt: UInt32 = ord(jobvt)
    let info = unsafe { LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m), 
                        IntNative(n), a.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr, IntNative(ldvt), superb.ptr) }
    var tuple: Tensor<Float64> * Tensor<Float64> * Tensor<Float64> = (u, s, vt)
    return tuple
}


public func testDgesvd() {
    print("    - testDgesvd\n")
    let LAPACK_COL_MAJOR: Int64 = 102
    var a: Tensor<Float64> = Tensor.fromMatrix(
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
    var s = Tensor<Float64>(min(m,n))
    let ldu: Int64 = m
    var u = Tensor<Float64>(ldu,m)
    let ldvt: Int64 = n
    var vt = Tensor<Float64>(ldvt,n)
    var superb = Tensor<Float64>(min(m,n))
    let info = unsafe { LAPACKE_dgesvd(IntNative(LAPACK_COL_MAJOR), UInt8(cjobu), UInt8(cjobvt), IntNative(m), 
                        IntNative(n), a.ptr, IntNative(lda), s.ptr, u.ptr, IntNative(ldu), vt.ptr, IntNative(ldvt), superb.ptr) }
    // for (i in 0..ldu) {
    //     for (j in 0..m) {
    //         print("${u[(i,j)]} ")
    //     }
    //     print("\n")
    // }


    // for (i in 0..min(m,n)) {
    //     print("${s[i]} ")
    // }
    // print("\n")


    // for (i in 0..ldvt) {
    //     for (j in 0..n) {
    //         print("${vt[(i,j)]} ")
    //     }
    //     print("\n")
    // }
}
public func testSvd() {
    print("    - testSvd\n")
    var a: Tensor<Float64> = Tensor.fromMatrix(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0]]
    )

    var tuple = unsafe { cj_dgesvd(a) }
    var u = tuple[0]
    var s = tuple[1]
    var vt = tuple[2]
    let m = a.getRows()
    let n = a.getCols()
    // for (i in 0..min(m,n)) {
    //     print("${s[i]} ")
    // }
    // print("\n")

    var expected_u: Tensor<Float64> = Tensor.fromMatrix(
        [[-0.386318, -0.922366],
         [-0.922366, 0.386318]]
    )
    assertApproxEqual(u, expected_u, atol:1e-6)

    // var expected_s: Tensor<Float64> = Tensor.fromMatrix(
    //     [[9.508032, 0.772870]]
    // )
    // assertApproxEqual(s, expected_s, atol:1e-6)

    var expected_vt: Tensor<Float64> = Tensor.fromMatrix(
        [[-0.428667, -0.566307, -0.703947],
         [0.805964, 0.112382, -0.581199],
         [0.408248, -0.816497, 0.408248]]
    )
    assertApproxEqual(vt, expected_vt, atol:1e-6)

    // for (i in 0..m) {
    //     for (j in 0..m) {
    //         print("${u[(i,j)]} ")
    //     }
    //     print("\n")
    // }



    // for (i in 0..n) {
    //     for (j in 0..n) {
    //         print("${vt[(i,j)]} ")
    //     }
    //     print("\n")
    // }


}