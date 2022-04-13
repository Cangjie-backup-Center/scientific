package stats.mcmc.rwmc
from std import math.*

import stats.continuous.uniformSample
import linear.*
import matplot.*
import stats.mcmc.plotTrace
import stats.mcmc.plotAcf
import stats.mcmc.ess
import stats.mcmc.mmd

class McmcModule {
    // Prior distribution
    var pre: Array<McmcDist>

    // Likelihood function
    var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64

    init(a: Array<McmcDist>, b: (Tensor<Float64>, Tensor<Float64>) -> Float64) {
        this.pre = a
        this.ll = b
    }
}

class ModuleParams {
    // Number of steps of random walk
    var draws = 10000

    // Number of steps for warmup (data not collected)
    var warmup = 1000

    // Step-size of the random walk
    var scale = 0.5

    // Covariance matrix
    var cov_mat: Tensor<Float64>

    init(draws: Int64, warmup: Int64, scale: Float64, n: Int64) {
        this.draws = draws
        this.warmup = warmup
        this.scale = scale
        this.cov_mat = eye(n)
    }

    init(draws: Int64, warmup: Int64, scale: Float64, cov_mat: Tensor<Float64>) {
        if (cov_mat.dims.size() != 2 || cov_mat.dims[0] != cov_mat.dims[1]) {
            throw IllegalArgumentException("ModuleParams init: cov_mat size illegal.")
        }
        this.draws = draws
        this.warmup = warmup
        this.scale = scale
        this.cov_mat = cov_mat
    }
}


func likelihood_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {

    // let params = Tensor.fromList([mu, std])
    let x: Tensor<Float64> = data
    let n = x.getRows()
    var res: Float64 = 0.0
    // print("ll- rows: ${n}\n")
    
    var i: Int64 = 0
    while(i < n) {
        i += 1
        // var temp = NormalMcmcDist.staticDensity(x.subtensor(Int64(i))[1], stopGradient<Float64>(param1) + stopGradient<Float64>(param2) * x.subtensor(Int64(i))[0], stopGradient<Float64>(param3))
        var temp = module.ll(x.subtensor(i), params)
        // print("ll-temp: ${temp}\n")
        if(temp < 0.000001) {
            temp = 0.000001
        }
        res = res + log(temp)
    }

    return res
}



//计算先验密度函数
func prior_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {

    let pre: Array<McmcDist> = module.pre
    var res: Float64 = 0.0
    let num = pre.size()
    if(num != params.getSize()) {
        throw IllegalArgumentException("prior_dens: pre_dist size incompatible with params size")
    }

    for(i in 0..num) {
        let x: Float64 = params[i]

        var temp: Float64 = pre[i].density(x)
        // print("pre-temp: ${temp}\n")
        if(temp < 0.000001) {
            temp = 0.000001
        }
        res += log(temp)
        // res += log(pre[i].density(x, dens_params))
    }

    return res
}

//后验密度函数的log
func log_target_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {

    // return likelihood_dens(params[0], params[1], data, module) + prior_dens(params, data, module)
    return likelihood_dens(params, data, module) + prior_dens(params, data, module)

}


class McmcSample {

    var module: McmcModule
    var init_val: Tensor<Float64>
    var input_data: Tensor<Float64>
    var mcmc_params: ModuleParams

    init(module: McmcModule, init_val: Tensor<Float64>, input_data: Tensor<Float64>, mcmc_params: ModuleParams) {
        this.module = module
        this.init_val = init_val
        this.input_data = input_data
        this.mcmc_params = mcmc_params
    }

    //采样过程
    static func rwmc_run(init_val: Tensor<Float64>, target_prob: (Tensor<Float64>, Tensor<Float64>, McmcModule) -> Float64, data: Tensor<Float64>, module: McmcModule, mcmc_params: ModuleParams, r: Random): Tensor<Float64> {
        //初始参数的数量
        var n_params = init_val.getSize()

        // print("init_val:\n")
        // for(i in 0..n_params) {
        //     print("${init_val[i]} ")
        // }
        // print("\n")

        //设置cov_matrix
        var cov_matrix: Tensor<Float64> = mcmc_params.cov_mat

        //记录accept的数量
        var n_accept: Int64 = 0


        // print("draws pre.....\n")
        //返回采样记录
        var draws: Tensor<Float64> = Tensor<Float64>(mcmc_params.draws, n_params)

        //当前采样
        var current_draw: Tensor<Float64> = init_val
        var new_draw: Tensor<Float64> = init_val

        let n_draws = mcmc_params.draws //采样数量
        let n_warmup = mcmc_params.warmup
        // print("scale: ${scale}\n")

        // Current likelihood value
        var current_llv = target_prob(current_draw, data, module)

        // print("[-2, 3, 0.5]:  ${target_prob(Tensor.fromList([-2.0, 3.0, 0.5]), data, module)}\n")
        // print("[-2, 3, 0.58]: ${target_prob(Tensor.fromList([-2.0, 3.0, 0.58]), data, module)}\n")
        // print("[-2, 3, 0.8]: ${target_prob(Tensor.fromList([-2.0, 3.0, 0.8]), data, module)}\n")
        // print("[-2, 3, 1.0]: ${target_prob(Tensor.fromList([-2.0, 3.0, 1.0]), data, module)}\n")
        
        var new_llv = current_llv

        // print("cov_mat pre......\n")
        let cov_mat: Tensor<Float64> = scaprod(mcmc_params.scale, mcmc_params.cov_mat)

        for (i in 0..(n_draws + n_warmup)) {
            // print("new_draw pre......\n")
            new_draw = tensorAdd(current_draw, matprod(cov_mat, randn(r, n_params, 0.0, 1.0).toMatrix()).toTensor())

            // print("new_llv pre......\n")
            new_llv = target_prob(new_draw, data, module)

            var alpha:Float64 = uniformSample(r)
            var comp_val = min(0.0, new_llv - current_llv)
            
            if(alpha < pow(E64, comp_val)) { 
                //参数更新
                current_draw = new_draw
                current_llv = new_llv

                if(i > n_warmup) {
                    draws[i - n_warmup] = current_draw
                    n_accept++
                }

            } else {
                if(i > n_warmup) {
                    draws[i - n_warmup] = current_draw
                }
            }
        }

        return draws

    }

    func run(r: Random): Tensor<Float64> {
        return rwmc_run(this.init_val, log_target_dens, this.input_data, this.module, this.mcmc_params, r)
    }
}


public func testRwmcNorm() {
    var r: Random = Random()
    r.setSeed(10)

    let n_data = 500
    let mu: Float64 = 2.0
    let sigma: Float64 = 1.0

    // Generate input data: normal distribution with mean 2.0 and std 1.0.
    let input_data: Tensor<Float64> = randn(r, n_data, mu, sigma).toMatrix()

    // Plot input data.
    hist(input_data.transpose().subtensor(0))
    save("./tests/imgs/mcmc/rwmc/norm/data.svg", "svg")
    clear()

    // Prior for mean: normal distribution with mean 2.0 and std 1.0
    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([2.0, 1.0]))

    // Prior for std: gamma distribution with alpha 2.0 and beta 1.0
    var pre_2: McmcDist = GammaMcmcDist(Tensor.fromList([2.0, 1.0]))

    // Likelihood function: given data x and current parameters, the
    // likelihood is given by the pdf of normal distribution with params
    // at value x.
    var ll = { x: Tensor<Float64>, params: Tensor<Float64> =>
                  return NormalMcmcDist.staticDensity(x[0], params[0], params[1]) }

    // Construct module from prior distributions and likelihood function.
    var module: McmcModule = McmcModule( [pre_1, pre_2], ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([4.0, 1.0])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.1, 2)

    // Run the Metropolis algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    plotTrace(draws_out, "rwmc/norm")

    plotAcf(draws_out, 100, "rwmc/norm")

    // plotMmd_linear(draws_out, beta_0_true, beta_1_true, tau_true, "hmc/linear", r)
}

public func testRwmcLinear() {
    let r = Random()
    r.setSeed(1)

	var N = 500
    let beta_0_true = -2.0
    let beta_1_true = 3.0
    let tau_true = 0.5

    // Generate input data: y = -2.0 * x + 3.0 + err
    var input_data: Tensor<Float64> = Tensor<Float64>(N, 2)
    for (i in 0..N) {
        input_data[(i, 0)] = nextUniformFloat64(r, 0.0, 4.0)
        input_data[(i, 1)] = normalSampleFloat64(r, beta_0_true + beta_1_true * input_data[(i, 0)], tau_true)
    }

    var x: Tensor<Float64> = input_data.transpose().subtensor(0)
    var y: Tensor<Float64> = input_data.transpose().subtensor(1)
    plot(x, y, line_spec: "Point")
    save("./tests/imgs/mcmc/rwmc/linear/data.svg", "svg")
    clear()

    // Intercept is a normal distribution with mean 0.0 and std 1.0
    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))

    // Slope is a normal distribution with mean 0.0 and std 1.0
    var pre_2: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))

    // Standard deviation of random error is a Gamma distribution with
    // alpha 2.0 and beta 1.0
    var pre_3: McmcDist = GammaMcmcDist(Tensor.fromList([2.0, 1.0]))

    // Likelihood function: compute the likelihood of x[1] if the
    // model is intercept + slope * x[0] + err.
    var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64 =
        { x: Tensor<Float64>, params: Tensor<Float64> =>
             return NormalMcmcDist.staticDensity(x[1], Tensor.fromList([params[0] + params[1] * x[0], params[2]])) }

    // Construct module from priors and likelihood function.
    var module: McmcModule = McmcModule( [pre_1, pre_2, pre_3], ll)
    
    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([0.0, 1.0, 2.0])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.1, 3)

    // Run the Metropolis algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    plotTrace(draws_out, "rwmc/linear")

    plotAcf(draws_out, 200, "rwmc/linear")

}

public func testRwmcPoisson() {
    let r = Random()
    r.setSeed(10)

    // Generate input data: Poisson distribution with lambda 5.0
	let N = 500
    let true_lambda: Float64 = 5.0
    let data: Tensor<Float64> = Tensor<Float64>(N, 1)
    for (i in 0..N) {
        data[(i, 0)] = Float64(poissonSample(r, true_lambda))
    }
    hist(data.transpose().subtensor(0))
    save("./tests/imgs/mcmc/rwmc/poisson/data.svg", "svg")
    clear()

    // Parameter of Poisson distribution is given by an exponential
    // distribution with parameter 2.0.
    var pre_1: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))

    // Likelihood function: pdf of the Poisson distribution with given
    // parameters at value x.
    var ll = { x: Tensor<Float64> , params: Tensor<Float64> =>
                  return PoissonMcmcDist.staticDensity(x[0], params)}

    // Construct module from priors and likelihood function.
    var module: McmcModule = McmcModule( [pre_1], ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([1.0])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.1, 1)

    // Run the Metropolis algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, data, mcmc_params).run(r)

    plotTrace(draws_out, "rwmc/poisson")
}