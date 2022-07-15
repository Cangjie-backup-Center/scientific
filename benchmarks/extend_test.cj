public interface Number<T> {}

public class Tensor<T> where T <: Number<T> {}

public interface TensorOp<T> <: Number<T> where T <: Number<T> {
    public func f(a: Tensor<T>, b: Tensor<T>): Unit {} 
}

main () {}
