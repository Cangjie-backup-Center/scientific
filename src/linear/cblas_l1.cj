// CBLAS Level 1 functions

package linear

foreign func cblas_sasum(n: Int64, a: CPointer<Float32>, incx: Int64): Float32
foreign func cblas_dasum(n: Int64, a: CPointer<Float64>, incx: Int64): Float64
foreign func cblas_scasum(n: Int64, a: CPointer<Unit>, incx: Int64): Float32
foreign func cblas_dzasum(n: Int64, a: CPointer<Unit>, incx: Int64): Float64

foreign func cblas_dcopy(n: Int64, a: CPointer<Unit>, incx: Int64, b: CPointer<Unit>, incy: Int64): Unit
foreign func cblas_zcopy(n: Int64, a: CPointer<Unit>, incx: Int64, b: CPointer<Unit>, incy: Int64): Unit

public func cj_sasum(a: Vector<Float32>): Float32 {
    let n = a.size()
    let res = unsafe { cblas_sasum(n, a.ptr, 1) }
    return res
}

public func cj_dasum(a: Vector<Float64>): Float64 {
    let n = a.size()
    let res = unsafe { cblas_dasum(n, a.ptr, 1) }
    return res
}

public func cj_scasum(a: Vector<Complex32>): Float32 {
    let n = a.size()
    let res = unsafe { cblas_scasum(n, a.ptr, 1) }
    return res
}

public func cj_dzasum(a: Vector<Complex64>): Float64 {
    let n = a.size()
    let res = unsafe { cblas_dzasum(n, a.ptr, 1) }
    return res
}

public func cj_dcopy(a: Vector<Float64>): Vector<Float64> {
    let n = a.size()
    let b = empty<Float64>(n)
    unsafe { cblas_dcopy(n, a.ptr, 1, b.ptr, 1) }
    return b
}

public func cj_dcopy(a: Matrix<Float64>): Matrix<Float64> {
    let r = a.getRows()
    let c = a.getCols()
    let b = empty<Float64>(r, c)
    unsafe { cblas_dcopy(r * c, a.ptr, 1, b.ptr, 1) }
    return b
}

public func cj_zcopy(a: Matrix<Complex64>): Matrix<Complex64> {
    let r = a.getRows()
    let c = a.getCols()
    let b = empty<Complex64>(r, c)
    unsafe { cblas_zcopy(r * c, a.ptr, 1, b.ptr, 1) }
    return b
}

public func test_sasum() {
    print("    - test_sasum\n")
    let a = vector<Float32>([1.0, 2.0])
    let s = cj_sasum(a)
    assertApproxEqual(s, Float32(3.0))
}

public func test_dasum() {
    print("    - test_dasum\n")
    let a = vector<Float64>([1.0, 2.0])
    let s = cj_dasum(a)
    assertApproxEqual(s, 3.0)
}

public func test_scasum() {
    print("    - test_scasum\n")
    let a = vector([Complex32(1.0, 2.0), Complex32(1.0, 3.0)])
    let s = cj_scasum(a)
    assertApproxEqual(s, Float32(7.0))
}

public func test_dzasum() {
    print("    - test_dzasum\n")
    let a = vector([Complex64(1.0, 2.0), Complex64(1.0, 3.0)])
    let s = cj_dzasum(a)
    assertApproxEqual(s, 7.0)
}

public func testCBlasLevel1() {
    test_sasum()
    test_dasum()
    test_scasum()
    test_dzasum()
}