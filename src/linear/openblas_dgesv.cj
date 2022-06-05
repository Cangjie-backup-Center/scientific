package linear

foreign func dgesv_(m: CPointer<Float64>, n: CPointer<Float64>, a: CPointer<Float64>, lda: CPointer<Float64>,
                     ipiv: CPointer<Int32>, b: CPointer<Float64>, ldb: CPointer<Float64>, info: CPointer<Float64>): Int64

public func wrapper_GESV(m: Int64, n: Int64, a: CPointer<Float64>, lda: Int64, ipiv: CPointer<Int32>, b: CPointer<Float64>, ldb: Int64, info: Int64) {
    let m2 = unsafe{ malloc(UIntNative(8 * 1)) }
    var mPtr = m2
    Int64.writeToPtr(mPtr, m)

    let n2 = unsafe{ malloc(UIntNative(8 * 1)) }
    var nPtr = n2
    Int64.writeToPtr(nPtr, n)

    let lda2 = unsafe{ malloc(UIntNative(8 * 1)) }
    var ldaPtr = lda2
    Int64.writeToPtr(ldaPtr, lda)

    let ldb2 = unsafe{ malloc(UIntNative(8 * 1)) }
    var ldbPtr = ldb2
    Int64.writeToPtr(ldbPtr, ldb)

    let info2 = unsafe{ malloc(UIntNative(8 * 1)) }
    var infoPtr = info2
    Int64.writeToPtr(infoPtr, info)

    let result = unsafe {dgesv_(mPtr, nPtr, a, ldaPtr, ipiv, b, ldbPtr, infoPtr)}
    unsafe { free(mPtr) }
    unsafe { free(nPtr) }
    unsafe { free(ldaPtr) }
    unsafe { free(ldbPtr) }
    unsafe { free(infoPtr) }
}

public func testOpenblasDgesv() {
    print("    - testOpenblasDgesv\n")
    
    let N: Int64 = 3
    let lda = N
    let ldb = N
    let info: Int64 = 1

    var A: Matrix<Float64> = Matrix<Float64>.fromMatrix(
        [[1.0, 2.0, 3.0],
         [4.0, 5.0, 6.0],
         [7.0, 8.0, 0.0]]
    )
    var B: Vector<Float64> = Vector<Float64>.fromList(
        [6.0, 15.0, 15.0]
    )
    var IPIV = Vector<Int32>(3, { i => Int32(0) })
    

    let result = wrapper_GESV(N, N, A.ptr, N, IPIV.ptr, B.ptr, N, info)
    // assertEqual(info, 0)
    
    var expected: Vector<Float64> = Vector.fromList(
        [1.0, 1.0, 1.0]
    )
    assertApproxEqual(B, expected)
}
