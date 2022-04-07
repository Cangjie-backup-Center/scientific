package stats.mcmc.hmc

import utils.*
import numbers.*
import stats.normal.*
import stats.continuous.*
import stats.discrete.*
import linear.Tensor
import stats.random.Random
from std import collection.*
from std import math.*

@differentiable
public func mylog(x: Float64): Float64 {
    return log(x)
}

@adjoint [primal: mylog]
public func logAdj(x: Float64): (Float64) * ((Float64) -> Float64) {
    return (
        log(x),
        { dy: Float64 => return dy / x }
    )
}

open class McmcDist {

    open func density(x: Float64): Float64 {
        return 0.0
    }

    open func density(x: Float64, params: Tensor<Float64>): Float64 {
        return 0.0
    }

    @differentiable[except: [this]]
    open func logDensity(x: Float64): Float64 {
        return 0.0
    }

    open func logDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return 0.0
    }
}

class NormalMcmcDist <: McmcDist {
    var mu: Float64
    var std: Float64

    init(mu: Float64, std: Float64) {
        this.mu = mu
	this.std = std
    }

    override func density(x: Float64): Float64 {
        return normalPDF(x, this.mu, this.std)
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return normalPDF(x, params[0], params[1])
    }

    // We only need logDensity up to a constant
    @differentiable[except: [this]]
    override func logDensity(x: Float64): Float64 {
        return -mylog(this.std) - ((x - this.mu) * (x - this.mu)) / (2.0 * this.std * this.std)
    }

    @differentiable
    static func staticLogDensity(x: Float64, mu: Float64, std: Float64): Float64 {
        return -mylog(std) - ((x - mu) * (x - mu)) / (2.0 * std * std) 
    }

    @differentiable[except: [x]]
    static func staticDensity(x: Float64, mu: Float64, std: Float64): Float64 {
        return normalPDF(x, mu, std)
    }
}


class UniformMcmcDist <: McmcDist {

    var start: Float64
    var end: Float64

    init(start: Float64, end: Float64) {
        this.start = start
	this.end = end
    }

    override func density(x: Float64): Float64 {
        if(x < this.start) {
            return 0.0
        } else if(x > this.end) {
            return 1.0
        } else {
            return 1.0 / (this.end - this.start)
        }
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        if(x < params[0]) {
            return 0.0
        } else if(x > params[1]) {
            return 1.0
        } else {
            return 1.0 / (params[1] - params[0])
        }
    }

}

class BinomialDist <: McmcDist {
    var n: Int64
    var p: Float64
    
    init(n: Int64, p: Float64) {
        this.n = n
	this.p = p
    }

    override func density(x: Float64): Float64 {
        return binomPDF(Int64(x), this.n, this.p)
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return binomPDF(Int64(x), Int64(params[0]), params[1])
    }

    static func staticDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return binomPDF(Int64(x), Int64(params[0]), params[1])
    }
}

class BetaMcmcDist <: McmcDist {
    var alpha: Float64
    var beta: Float64
     
    init(alpha: Float64, beta: Float64) {
        this.alpha = alpha
	this.beta = beta
    }

    override func density(x: Float64): Float64 {
        return Float64(betaPDF(x, this.alpha, this.beta))
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return Float64(betaPDF(x, params[0], params[1]))
    }
    
    static func staticDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return Float64(betaPDF(x, params[0], params[1]))
    }
    

    // //prior(beta) * likelihood(binomial) 二项分布的p的共轭先验分布为beta分布
    // operator func *(likelihood: BinomialMcmcDist): BetaMcmcDist {
    //     if(likelihood.data.size() == 1) {
    //         let data_sum: Float32 = Float32(likelihood.data[0].sum())     //Tensor求和
    //         let n: Float32 = Float32(likelihood.data[0].size())
    //         let alpha_new = data_sum + params["alpha"]
    //         let beta_new = n * params["N"] - data_sum + params["beta"]
    //         return BetaMcmcDist(Post, HashMap<String, Float32>([("alpha", alpha_new), ("beta", beta_new)]))
    //     }
    // }
}


class ExponentialMcmcDist <: McmcDist {
    var lambda: Float64

    init(lambda: Float64) {
        this.lambda = lambda
    }
    
    override func density(x: Float64): Float64 {
        return exponentialPDF(x, this.lambda)
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return exponentialPDF(x, params[0])
    }
    
    @differentiable[except: [this]]
    override func logDensity(x: Float64): Float64 {
        return mylog(this.lambda) + (-this.lambda * x)
    }

    static func staticDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return exponentialPDF(x, params[0])
    }

    @differentiable
    static func staticLogDensity(x: Float64, lambda: Float64): Float64 {
        return mylog(lambda) + (-lambda * x)
    }
}


class PoissonMcmcDist <: McmcDist {
    var lambda: Float64
    
    init(lambda: Float64) {
        this.lambda = lambda
    }

    override func density(x: Float64): Float64 {
        return poissonPDF(Int64(x), this.lambda)
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return poissonPDF(Int64(x), params[0])
    }
    
    static func staticDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return poissonPDF(Int64(x), params[0])
    }

    static func staticLogDensity(x: Float64, lambda: Float64): Float64 {
        return mylog(poissonPDF(Int64(x), lambda))
    }

}

class GammaMcmcDist <: McmcDist {
    var alpha: Float64
    var beta: Float64

    init(alpha: Float64, beta: Float64) {
        this.alpha = alpha
	this.beta = beta
    }
    
    override func density(x: Float64): Float64 {
        return Float64(gammaPDF(x, this.alpha, this.beta))
    }

    override func density(x: Float64, params: Tensor<Float64>): Float64 {
        return Float64(gammaPDF(x, params[0], params[1]))
    }

    override func logDensity(x: Float64): Float64 {
        return this.alpha * mylog(this.beta) - gammaLog(this.alpha) + (this.alpha - 1.0) * mylog(x) - this.beta * x
    }

    static func staticLogDensity(x: Float64, alpha: Float64, beta: Float64): Float64 {
        return alpha * mylog(beta) - gammaLog(alpha) + (alpha - 1.0) * mylog(x) - beta * x
    }

    static func staticDensity(x: Float64, params: Tensor<Float64>): Float64 {
        return Float64(gammaPDF(x, params[0], params[1]))
    }

    // //prior(gamma) * likelihood(exponential) 指数分布的lambda的共轭先验分布为gamma分布
    // operator func *(likelihood: ExponentialMcmcDist): GammaMcmcDist {

    //     if(likelihood.data.size() == 1) {
    //         let data_sum: Float32 = Float32(likelihood.data[0].sum())     //Tensor求和
    //         let n: Float32 = Float32(likelihood.data[0].size())  //样本数量n
    //         let alpha_new: Float32 = n + params["alpha"]
    //         let beta_new: Float32 = data_sum + params["beta"]
    //         return GammaMcmcDist(Post, HashMap<String, Float32>([("alpha", alpha_new), ("beta", beta_new)]))
    //     }

    // }

    // //prior(gamma) * likelihood(poisson) gamma分布的lambda的共轭先验分布为gamma分布
    // operator func *(likelihood: PoissonMcmcDist): GammaMcmcDist {

    //     if(likelihood.data.size() == 1) {
    //         let data_sum: Float64 = Float64(likelihood.data[0].sum())     //Tensor求和
    //         let n: Float64 = Float64(likelihood.data[0].size())  //样本数量n
    //         let alpha_new: Float64 = data_sum + params["alpha"]
    //         let beta_new: Float64 = n + params["beta"]
    //         return GammaMcmcDist(Post, HashMap<String, Float32>([("alpha", alpha_new), ("beta", beta_new)]))
    //     }

    // }

    // //prior(gamma) * likelihood(gamma) gamma分布的β参数的共轭先验分布为gamma分布
    // operator func *(likelihood: PoissonMcmcDist): GammaMcmcDist {

    //     if(likelihood.data.size() == 1) {

    //         let data_sum: Float64 = Float64(likelihood.data[0].sum())     //Tensor求和
    //         let n: Float64 = Float64(likelihood.data[0].size())  //样本数量n
    //         let alpha_0: Float64 = this.params["alpha"]
    //         let beta_0: Float64 = this.params["beta"]
    //         let alpha_1: Float64 = likelihood.params["alpha"]
    //         let beta_1: Float64 = likelihood.params["beta"]

    //         let alpha_new: Float64 = alpha_0 + n * alpha_1
    //         let beta_new: Float64 = data_sum + beta_0 
    //         return GammaMcmcDist(Post, HashMap<String, Float64>([("alpha", alpha_new), ("beta", beta_new)]))
    //     }

    // }

}