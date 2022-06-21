package numbers


foreign func c_writeComplex(ptr: Int64, real: Float64, imag: Float64): Unit
foreign func c_getComplexReal(ptr: Int64): Float64
foreign func c_getComplexImag(ptr: Int64): Float64

public record Complex64 {
    public var real: Float64
    public var imag: Float64

    public init(real: Float64, imag: Float64) {
        this.real = real
        this.imag = imag
    }

    public func normsq(): Float64 {
        return this.real * this.real + this.imag * this.imag
    }

    public func norm(): Float64 {
        return sqrt(this.normsq())
    }

    public func conjugate(): Complex64 {
        return Complex64(this.real, -this.imag)
    }
}

public func readComplex(ptr: CPointer<Unit>): Complex64 {
    let real = unsafe { c_getComplexReal(ptr.getAddress()) }
    let imag = unsafe { c_getComplexImag(ptr.getAddress()) }
    return Complex64(real, imag)
}

public func writeComplex(ptr: CPointer<Unit>, x: Complex64): Unit {
    unsafe { c_writeComplex(ptr.getAddress(), x.real, x.imag) }
}

extend Complex64 <: Number<Complex64> {
    public static func fromInt(n: Int64): Complex64 {
        return Complex64(Float64(n), 0.0)
    }

    public static func getSize(): UInt64 {
        return 16
    }

    public static func getType(): String {
        return "Complex64"
    }

    public operator func +(x: Complex64): Complex64 {
        return Complex64(this.real + x.real, this.imag + x.imag)
    }

    public operator func -(x: Complex64): Complex64 {
        return Complex64(this.real - x.real, this.imag - x.imag)
    }

    public operator func *(x: Complex64): Complex64 {
        return Complex64(this.real * x.real - this.imag * x.imag,
                         this.real * x.imag + this.imag * x.real)
    }

    public operator func ==(x: Complex64): Bool {
        return this.real == x.real && this.imag == x.imag
    }

    public operator func !=(x: Complex64): Bool {
        return this.real != x.real || this.imag != x.imag
    }
}

extend Complex64 <: ToString {
    public func toString(): String {
        return this.real.toString() + "+" + this.imag.toString() + "i"
    }
}

public func assertApproxEqual(a: Complex64, b: Complex64, atol!:Float64 = 1e-7): Unit {
    if (abs(a.real - b.real) < atol || abs(a.imag - b.imag) < atol) {
        return ()
    } else {
        print("a = ${a}, b = ${b}\n")
        throw AssertionException()
    }
}

public func testComplex() {
    let x = Complex64(2.0, 1.0)
    assertApproxEqual(x.normsq(), 5.0, atol:1e-10)
    assertApproxEqual(x.norm(), 2.23606797749979, atol:1e-10)

    let y = Complex64(1.0, 1.0)
    assertApproxEqual(x + y, Complex64(3.0, 2.0), atol:1e-10)
    assertApproxEqual(x - y, Complex64(1.0, 0.0), atol:1e-10)
    assertApproxEqual(x * y, Complex64(1.0, 3.0), atol:1e-10)
    assertApproxEqual(x.conjugate(), Complex64(2.0, -1.0), atol:1e-10)
}
