package scientific.stats.mcmc.rwmc

import scientific.utils.*
import scientific.numbers.*
import scientific.stats.normal.*
import scientific.stats.continuous.*
import scientific.stats.discrete.*
import scientific.linear.Vector
import scientific.stats.random.Random
import std.collection.*
import std.math.*


open class McmcDist {

    var params = vector<Float64>([0.0, 1.0])

    open public func density(x: Float64): Float64 {
        return 0.0
    }

    open public func density(x: Float64, params: Vector<Float64>): Float64 {
        return 0.0
    }
    
}

class NormalMcmcDist <: McmcDist {

    init() {
        this.params = vector<Float64>([0.0, 1.0]) //params:[mu, std]
    }

    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return normalPDF(x, params[0], params[1])
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return normalPDF(x, params[0], params[1])
    }

    @Differentiable[except: [x]]
    static func staticDensity(x: Float64, mu: Float64, std: Float64): Float64 {
        return normalPDF(x, mu, std)
    }

    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
        return normalPDF(x, params[0], params[1])
    }


    // //prior(normal) * likelihood(nromal) 正态分布的均值μ的共轭先验分布为正态分布
    // operator func *(likelihood: NormalMcmcDist): NormalMcmcDist {
        
    //     if(likelihood.data.size() == 1) {
    //         let mu_0:Float64 = this.params["mu"]
    //         let theta_0:Float64 = this.params["sd"]
    //         let mu_1:Float64 = likelihood.params["mu"]
    //         let theta_1:Float64 = likelihood.params["sd"]
    //         let data_sum:Float64 = likelihood.data[0].sum()    //Tensor求和
    //         let mean_new = (theta_0 * data_sum + theta_1 * mu_0) / (Float64(likelihood.data.size()) * theta_0 + theta_1)
    //         let var_new = (theta_0 * theta_1) / (Float64(likelihood.data.size()) * theta_0 + theta_1)
    //         let params_new = 
    //         return NormalMcmcDist(Post, HashMap<String, Float64>([("mu", mean_new), ("sd", var_new)]))
    //     }
    // }
}

class UniformMcmcDist <: McmcDist {

    init() {
        this.params = vector<Float64>([0.0, 1.0])//params: [lowerBound, upperBound] 
    }

    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        if(x < params[0]) {
            return 0.0
        } else if(x > params[1]) {
            return 1.0
        } else {
            return (x - params[0]) / (params[1] - params[0])
        }
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        if(x < params[0]) {
            return 0.0
        } else if(x > params[1]) {
            return 1.0
        } else {
            return (x - params[0]) / (params[1] - params[0])
        }
    }

}

class BinomialDist <: McmcDist {

    init() {
        this.params = vector<Float64>([10.0, 0.5])  //params: [n, p]
    }
    
    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return binomPDF(Int64(x), Int64(params[0]), params[1])
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return binomPDF(Int64(x), Int64(params[0]), params[1])
    }

    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
        return binomPDF(Int64(x), Int64(params[0]), params[1])
    }

}

class BetaMcmcDist <: McmcDist {

    init() {
        this.params = vector<Float64>([1.0, 1.0])  //params: [alpha, beta]
    }
    
    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return Float64(betaPDF(x, params[0], params[1]))
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return Float64(betaPDF(x, params[0], params[1]))
    }
    
    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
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

    init() {
        this.params = vector<Float64>([1.0])  //params: [lambda]
    }
    
    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return exponentialPDF(x, this.params[0])
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return exponentialPDF(x, params[0])
    }
    
    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
        return exponentialPDF(x, params[0])
    }

}

class PoissonMcmcDist <: McmcDist {

    init() {
        this.params = vector<Float64>([1.0])  //params: [lambda]
    }
    
    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return poissonPDF(Int64(x), this.params[0])
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return poissonPDF(Int64(x), params[0])
    }
    
    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
        return poissonPDF(Int64(x), params[0])
    }

}

class GammaMcmcDist <: McmcDist {

    init() {
        this.params = vector<Float64>([1.0])
    }
    
    init(params: Vector<Float64>) {
        this.params = params
    }

    override public func density(x: Float64): Float64 {
        return Float64(gammaPDF(x, params[0]))
    }

    override public func density(x: Float64, params: Vector<Float64>): Float64 {
        return Float64(gammaPDF(x, params[0]))
    }

    static func staticDensity(x: Float64, params: Vector<Float64>): Float64 {
        return Float64(gammaPDF(x, params[0]))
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