package numbers

public class Complex<T> where T <: Float<T> {
    var real: T
    var imag: T

    init(real: T, imag: T) {
        this.real = real
        this.imag = imag
    }

    public operator func +(x: Complex<T>): Complex<T> {
        return Complex<T>(this.real + x.real, this.imag + x.imag)
    }

    public operator func -(x: Complex<T>): Complex<T> {
        return Complex<T>(this.real + x.real, this.imag + x.imag)
    }

    public operator func *(x: Complex<T>): Complex<T> {
        return Complex<T>(this.real * x.real - this.imag * x.imag,
                          this.real * x.imag + this.imag * x.real)
    }

    public func normsq(): T {
        return this.real * this.real + this.imag * this.imag
    }

    public func norm(): T {
        return T.sqrt(this.normsq())
    }

    public static func fromInt(n: Int64): Complex<T> {
        return Complex<T>(T.fromInt(n), T.fromInt(0))
    }

    public static func getSize(): UInt64 {
        return 2 * T.getSize()
    }

    public static func getType(): String {
        return "Complex<${T.getType()}>"
    }

    public operator func ==(x: Complex<T>): Bool {
        return this.real == x.real && this.imag == x.imag
    }

    public operator func !=(x: Complex<T>): Bool {
        return this.real != x.real || this.imag != x.imag
    }
}

extend Complex<T> <: Number<Complex<T>> where T <: Float<T> {

}

public func testComplex() {
    let x = Complex<Float64>(2.0, 1.0)
    assertApproxEqual(x.normsq(), 5.0, atol:1e-10)
    assertApproxEqual(x.norm(), 2.23606797749979, atol:1e-10)
}
