@C
public struct Complex64 {
    public var real: Float64
    public var imag: Float64
    public init(real: Float64, imag: Float64) {
        this.real = real
        this.imag = imag
    }
}

public interface Number<T> {
    operator func +(right: T): T
}

extend Complex64 <: Number<Complex64> {
    public operator func +(right: Complex64): Complex64 {
        return Complex64(this.real + right.real, this.imag + right.imag)
    }
}

main() {}
