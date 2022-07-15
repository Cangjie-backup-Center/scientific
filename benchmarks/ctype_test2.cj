public struct Complex64 {
    public var real: Float64
    public var imag: Float64
    public init(real: Float64, imag: Float64) {
        this.real = real
        this.imag = imag
    }
}

public interface Number<T> {}

extend Complex64 <: Number<Complex64> {}

public class Tensor<T> where T <: Number<T> {
    public var ptr: CPointer<T> = CPointer<T>()
    public init() {}
}

main() {
    let a = Tensor<Complex64>()
}