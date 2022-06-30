public interface Evaluable {
    func eval(x: Float64): Float64
}

struct Func <: Evaluable {
    @differentiable[except: [this]]
    public func eval(x: Float64): Float64 {
        return x
    }
}

struct Func2 <: Evaluable {
    @differentiable[except: [this]]
    public func eval(x: Float64): Float64 {
        return x * x
    }
}

@differentiable[except: [ev]]
func eval<T>(ev: T, x: Float64): Float64 where T <: Evaluable {
    return ev.eval(x)
}

func main() {
    let a = eval<Func>(Func(), 3.0)
    print("${a}\n")
    let b = grad(eval<Func>, (Func(), 3.0))
    print("${b}\n")
    let c = eval<Func2>(Func2(), 3.0)
    print("${c}\n")
    let d = grad(eval<Func2>, (Func2(), 3.0))
    print("${d}\n")
    return
}