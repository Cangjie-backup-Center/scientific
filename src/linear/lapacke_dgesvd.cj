 package linear


// foreign func LAPACKE_dgesvd(matrix_layout: IntNative, jobu: UInt8, jobvt: UInt8, m: IntNative, n: IntNative, a: Int64, 
//                             lda: IntNative, s: Int64, u: Int64, ldu: IntNative, vt: Int64, ldvt: IntNative, 
//                             superb: Int64): Int64

// external func cj_dgesvd(matrix_layout: Int64, jobu: UInt8, jobvt: UInt8, m: Int64, n: Int64, a: Int64, lda: Int64, 
//                         s: Int64, u:Int64, ldu: Int64, vt: Int64, ldvt: Int64, superb: Int64): Int64 {

//     let cjobu: UInt32 = ord(jobu)
//     let cjobvt: UInt32 = ord(jobvt)
//     let info = unsafe { LAPACKE_dgesvd(IntNative(matrix_layout), UInt8(jobu), UInt8(jobvt), IntNative(m), IntNative(n),
//                         a, IntNative(lda), s, u, IntNative(ldu), vt, IntNative(ldvt), superb) }
//     return info
// }


// external func testDgesvd() {
    


// }