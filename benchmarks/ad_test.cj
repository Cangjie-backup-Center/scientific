interface Expr {
    @differentiable[except: [this]]
    func eval(param1: Float64, param2: Float64): Float64
}

class Var1 <: Expr {
    init() {}

    @differentiable[except: [this]]
    public func eval(param1: Float64, param2: Float64): Float64 {
        return param1
    }
}

class Var2 <: Expr {
    init() {}

    @differentiable[except: [this]]
    public func eval(param1: Float64, param2: Float64): Float64 {
        return param2
    }
}

class Const <: Expr {
    var val: Float64
    
    init(val: Float64) {
        this.val = val
    }

    @differentiable[except: [this]]
    public func eval(param1: Float64, param2: Float64): Float64 {
        return param2
    }
}

class Plus <: Expr {
    var e1: Expr
    var e2: Expr

    init(e1: Expr, e2: Expr) {
        this.e1 = e1
        this.e2 = e2
    }

    @differentiable[except: [this]]
    public func eval(param1: Float64, param2: Float64): Float64 {
        return this.e1.eval(param1, param2) + this.e2.eval(param1, param2)
    }
}

class Times <: Expr {
    var e1: Expr
    var e2: Expr

    init(e1: Expr, e2: Expr) {
        this.e1 = e1
        this.e2 = e2
    }

    @differentiable[except: [this]]
    public func eval(param1: Float64, param2: Float64): Float64 {
        return this.e1.eval(param1, param2) + this.e2.eval(param1, param2)
    }
}

@differentiable[except: [e]]
func evalExpr(e: Expr, param1: Float64, param2: Float64) {
    return e.eval(param1, param2)
}

func main() {
    let e1 = Times(Var1(), Var2())
    let a = evalExpr(e1, 2.0, 3.0)
    let b = grad(evalExpr, (e1, 2.0, 3.0))
    print("${a}\n")
    print("${b[0]} ${b[1]}\n")
    return
}