class Evaluator {
    var f: (Float64) -> Float64

    init(f: (Float64) -> Float64) {
        this.f = f
    }

    @differentiable[except: [this]]
    func eval(x: Float64): Float64 {
        return f(x)
    }
}

@differentiable[except: [e]]
func eval(e: Evaluator, x: Float64): Float64 {
    return e.eval(x)
}

func main() {
    let e = Evaluator({x: Float64 => return x * x})
    let a = eval(e, 3.0)
    print("${a}\n")
    let b = grad(eval, (e, 3.0))
    print("${b}\n")
    return
}