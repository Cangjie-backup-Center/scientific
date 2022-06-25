package ode

from std import math.*
from std import collection.*

import matplot.*
import linear.*

let MIN_FACTOR: Float64 = 0.2
let MAX_FACTOR: Float64 = 10.0
let SAFETY: Float64 = 0.9

public func fun1(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    if (j == 1) {
        return 2.0 * y[1] - y[0]
    } else {
        return y[1]
    }
}

public func fun2(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    if (j == 2) {
        return 2.0 * y[2] - y[1] + 2.0 * y[0]
    }
    if (j == 1) {
        return y[2]
    } else {
        return y[1]
    }
}

public func fun3(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    return y[0] * y[0] * cos(x + y[0])
}

public func fun4(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    if (j == 2) {
        return -0.5 * y[1] * y[2] + 0.25 * sin(x) * sin(x)
    }
    if (j == 1) {
        return 1.25 * y[1] * y[3]
    } else {
        return -2.0 * y[2] * y[3]
    }
}

public func fun5(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    if (j == 1) {
        return x * x - y[1]
    } else {
        return y[1]
    }
}

public func fun6(x: Float64, y: Array<Float64>, j: Int64): Float64 {
    return y[0] * y[0] * (cos(x) - sin(x)) - y[0]
}

open class OdeSolver {
    var fun: (Float64, Array<Float64>, Int64) -> Float64
    var t_bound: Float64
    var n: Int64
    var direction: Float64
    var t: Float64
    var y: Array<Float64>
    var step_size: Float64

    init(fun: (Float64, Array<Float64>, Int64) -> Float64, t0: Float64, y0: Array<Float64>, t_bound: Float64) {
        this.fun = fun
        this.t = t0
        this.t_bound = t_bound
        this.n = y0.size()
        if (t_bound > t0) {
            this.direction = 1.0
        } else {
            this.direction = -1.0
        }
        this.y = y0
        this.step_size = 0.01
        this.n = y0.size()
    }
}

open class RungeKutta <: OdeSolver {
    var A: Matrix<Float64> = empty(0, 0)
    var B: Vector<Float64> = empty(0)
    var C: Vector<Float64> = empty(0)
    var E: Vector<Float64> = empty(0)
    var P: Matrix<Float64> = empty(0, 0)
    var n_stages: Int64
    var y_new: Array<Float64>
    var max_step: Float64
    var atol: Float64
    var rtol: Float64
    var h: Float64
    var K: Matrix<Float64> = empty(0, 0)

    init(fun: (Float64, Array<Float64>, Int64) -> Float64, t0: Float64, y0: Array<Float64>,
         t_bound: Float64, atol: Float64, rtol: Float64, n_stages: Int64) {
        super(fun, t0, y0, t_bound)
        this.max_step = 1.0
        this.rtol = rtol
        this.atol = atol
        this.y_new = y0
        this.n_stages = n_stages
        this.h = this.step_size
        this.K = empty(n_stages, n)
    }

    public func step() {
        //println("step: ${t}")
        h = min(step_size, abs(t_bound - t))
        var y_work = y
        for (i in 0..n_stages) {
            for (j in 0..n) {
                K[i, j] = h * fun(t + C[i] * h, y_work, j)
            }
            y_work = y 
            if (i < n_stages - 1) {
              for (j in 0..n) {
                  for (l in 0..i) {
                      y_work[j] = y_work[j] + A[l+1, i] * K[i, j]
                  }
              }
            }
        }
        t = t + h
        for (i in 0..n) {
            for (j in 0..n_stages) {
                y_new[i] = y_new[i] + B[j] * K[j, i]
            }
        }
        y = y_new
    }
}

class RK23 <: RungeKutta {
    init(fun: (Float64, Array<Float64>, Int64) -> Float64, t0: Float64, y0: Array<Float64>,
         t_bound: Float64, atol: Float64, rtol: Float64) {
      super(fun, t0, y0, t_bound, atol, rtol, 3)
      this.C = vector([0.0, 1.0/2.0, 3.0/4.0])
      this.A = matrix([[0.0, 0.0, 0.0],
                       [1.0/2.0, 0.0, 0.0],
                       [0.0, 3.0/4.0, 0.0]])
      this.B = vector([2.0/9.0, 1.0/3.0, 4.0/9.0])
      this.E = vector([5.0/72.0, -1.0/12.0, -1.0/9.0, 1.0/8.0])
      this.P = matrix([[1.0, -4.0 / 3.0, 5.0 / 9.0],
                       [0.0, 1.0, -2.0/3.0],
                       [0.0, 4.0/3.0, -8.0/9.0],
                       [0.0, -1.0, 1.0]])
    }
}

class RK45 <: RungeKutta {
    init(fun: (Float64, Array<Float64>, Int64) -> Float64, t0: Float64, y0: Array<Float64>,
         t_bound: Float64, atol: Float64, rtol: Float64) {
        super(fun, t0, y0, t_bound, atol, rtol, 6)
        this.C = vector(
            [0.0, 1.0/5.0, 3.0/10.0, 4.0/5.0, 8.0/9.0, 1.0]
        )
        this.A = matrix([
            [0.0, 0.0, 0.0, 0.0, 0.0],
            [1.0/5.0, 0.0, 0.0, 0.0, 0.0],
            [3.0/40.0, 9.0/40.0, 0.0, 0.0, 0.0],
            [44.0/45.0, -56.0/15.0, 32.0/9.0, 0.0, 0.0],
            [19372.0/6561.0, -25360.0/2187.0, 64448.0/6561.0, -212.0/729.0, 0.0],
            [9017.0/3168.0, -355.0/33.0, 46732.0/5247.0, 49.0/176.0, -5103.0/18656.0]
        ])
        this.B = vector(
            [35.0/384.0, 0.0, 500.0/1113.0, 125.0/192.0, -2187.0/6784.0, 11.0/84.0]
        )
        this.E = vector(
            [-71.0/57600.0, 0.0, 71.0/16695.0, -71.0/1920.0, 17253.0/339200.0, -22.0/525.0, 1.0/40.0]
        )
        this.P = matrix([
            [1.0, -8048581381.0/2820520608.0, 8663915743.0/2820520608.0, -12715105075.0/11282082432.0],
            [0.0, 0.0, 0.0, 0.0],
            [0.0, 131558114200.0/32700410799.0, -68118460800.0/10900136933.0, 87487479700.0/32700410799.0],
            [0.0, -1754552775.0/470086768.0, 14199869525.0/1410260304.0, -10690763975.0/1880347072.0],
            [0.0, 127303824393.0/49829197408.0, -318862633887.0/49829197408.0, 701980252875.0 / 199316789632.0],
            [0.0, -282668133.0/205662961.0, 2019193451.0/616988883.0, -1453857185.0/822651844.0],
            [0.0, 40617522.0/29380423.0, -110615467.0/29380423.0, 69997945.0/29380423.0]
        ])
    }
}

public func solveIvp(fun: (Float64, Array<Float64>, Int64) -> Float64, t0: Float64,
                     t_bound: Float64, y0: Array<Float64>, method: String,
                     atol: Float64, rtol: Float64): (Vector<Float64>, Array<Vector<Float64>>) {
    var solver: RungeKutta
    if (method == "rk45") {
        solver = RK45(fun, t0, y0, t_bound, atol, rtol)
    } else if (method == "rk23") {
        solver = RK23(fun, t0, y0, t_bound, atol, rtol)
    } else {
        throw IllegalArgumentException("solveIvp: no such method")
    }

    let dim = y0.size()
    var list_x = ArrayList<Float64>()
    let list_y = Array<ArrayList<Float64>>(dim, {i => ArrayList<Float64>()})

    list_x.append(t0)
    for (i in 0..dim) {
        list_y[i].append(y0[i])            
    }
    while (solver.t != t_bound) {
        solver.step()
        list_x.append(solver.t)
        for (i in 0..dim) {
            list_y[i].append(solver.y[i])
        }
    }
    let vec_x = vector(list_x.toArray())
    let vec_y = Array<Vector<Float64>>(dim, {i => vector<Float64>(list_y[i].toArray())})
    return (vec_x, vec_y)
}

public func testOde1() {
    var (vec_x, vec_y) = solveIvp(fun3, 0.0, 100.0, Array<Float64>([0.2]), "rk45", 1e-3, 1e-6)
    plot(vec_x, vec_y[0])
    xlabel("t")
    ylabel("y(t)")
    title("Solution to ODE y'=y^2cos(t+y)")
    save("./tests/imgs/ode/rk_45.svg", "svg")
    clear()
}

public func testOde2() {
    var (vec_x, vec_y) = solveIvp(fun3, 0.0, 100.0, Array<Float64>([0.2]), "rk23", 1e-3, 1e-6)
    plot(vec_x, vec_y[0])
    xlabel("t")
    ylabel("y(t)")
    title("Solution to ODE y'=y^2cos(t+y)")
    save("./tests/imgs/ode/rk_23.svg", "svg")
    clear()
}

public func testOde3() {
    var (vec_x, vec_y) = solveIvp(fun1, 0.0, 2.0, Array<Float64>([1.0, 0.0]), "rk45", 1e-3, 1e-6)
    plot(vec_x, vec_y[0])
    hold(true)
    plot(vec_x, vec_y[1])
    xlabel("t")
    ylabel("y(t)")
    title("Solution to ODE y1'=y2, y2'=2*y2-y1")
    save("./tests/imgs/ode/rk_45_fun1.svg", "svg")
    clear()
}

public func testOde() {
    testOde1()
    testOde2()
    testOde3()
}
