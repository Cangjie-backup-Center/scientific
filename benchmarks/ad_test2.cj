public interface Evaluable {
    @differentiable
    static func eval(x: Float64): Float64
}

record Func <: Evaluable {
    @differentiable
    public static func eval(x: Float64): Float64 {
        return x
    }
}

record Func2 <: Evaluable {
    @differentiable
    public static func eval(x: Float64): Float64 {
        return x * x
    }
}

class Evaluator<T> where T <: Evaluable {
    @differentiable[except: [this]]
    func eval(x: Float64): Float64 {
        return T.eval(x)
    }
}

@differentiable[except: [e]]
func eval<T>(e: Evaluator<T>, x: Float64): Float64 where T <: Evaluable {
    return e.eval(x)
}

func main() {
    let e = Evaluator<Func>()
    let a = e.eval(3.0)
    print("${a}\n")
    // let b = grad(eval<Func>, (e, 3.0))
    // print("${b}\n")
    return
}