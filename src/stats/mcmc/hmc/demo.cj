package stats.mcmc.hmc
from std import math.*

import stats.continuous.uniformSample
import linear.*
import matplot.*
import stats.mcmc.plotTrace
import utils.AssertionException


interface McmcModule {
    /* Return the number of parameters */
    func numParam(): Int64

    /* Given parameters and data, return the log of likelihood */
    func logDensity(params: Tensor<Float64>, data: Tensor<Float64>): Float64

    /* Given parameters and data, return the gradient of log of likelihood
       with respect to the parameters. */
    func gradLogDensity(params: Tensor<Float64>, data: Tensor<Float64>): Tensor<Float64>
}

@differentiable[except: [data, module]]
func logDensity1(param: Float64, data: Tensor<Float64>, module: McmcModule1) {
    return module.logDensity(param, data)
}

@differentiable[except: [data, module]]
func logDensity2(param1: Float64, param2: Float64, data: Tensor<Float64>, module: McmcModule2) {
    return module.logDensity(param1, param2, data)
}

@differentiable[except: [data, module]]
func logDensity3(param1: Float64, param2: Float64, param3: Float64, data: Tensor<Float64>, module: McmcModule3) {
    return module.logDensity(param1, param2, param3, data)
}

class McmcModule1 <: McmcModule {
    /* Prior distribution for the parameters. */
    var pre: McmcDist

    /* Likelihood function */
    var ll: (Float64, Tensor<Float64>) -> Float64

    init(pre: McmcDist, ll: (Float64, Tensor<Float64>) -> Float64) {
        this.pre = pre
        this.ll = ll
    }

    public func numParam(): Int64 {
        return 1
    }

    @differentiable[except: [this, data]]
    func logDensity(param1: Float64, data: Tensor<Float64>): Float64 {
        let n = Float64(data.getRows())
        var res: Float64 = 0.0

        res = res + this.pre.logDensity(param1)

        var i = 0.0
        while (stopGradient<Float64>(i) < n) {
            i = i + 1.0
            // res = res + this.ll(param1, data.subtensor(Int64(i)))
        }
        return res
    }

    public func logDensity(params: Tensor<Float64>, data: Tensor<Float64>): Float64 {
        return this.logDensity(params[0], data)
    }

    public func gradLogDensity(params: Tensor<Float64>, data: Tensor<Float64>): Tensor<Float64> {
        let val = grad(logDensity1, (params[0], data, this))
        var grad_out = Tensor<Float64>(1)
        grad_out[0] = val
        return grad_out
    }
}

class McmcModule2 <: McmcModule {
    /* Prior distribution for the parameters. */
    var pre1: McmcDist
    var pre2: McmcDist

    /* Likelihood function */
    var ll: (Float64, Float64, Tensor<Float64>) -> Float64

    init(pre1: McmcDist, pre2: McmcDist, ll: (Float64, Float64, Tensor<Float64>) -> Float64) {
        this.pre1 = pre1
        this.pre2 = pre2
        this.ll = ll
    }

    public func numParam(): Int64 {
        return 2
    }

    @differentiable[except: [this, data]]
    func logDensity(param1: Float64, param2: Float64, data: Tensor<Float64>): Float64 {
        let n = Float64(data.getRows())
        var res: Float64 = 0.0

        res = res + this.pre1.logDensity(param1)
        res = res + this.pre2.logDensity(param2)

        var i = 0.0
        while (stopGradient<Float64>(i) < n) {
            i = i + 1.0
            let x = data.subtensor(Int64(i))
            res = res + NormalMcmcDist.staticLogDensity(x[0], param1, param2)
            // res = res + this.ll(param1, param2, data.subtensor(Int64(i)))
        }
        return res
    }

    public func logDensity(params: Tensor<Float64>, data: Tensor<Float64>): Float64 {
        return this.logDensity(params[0], params[1], data)
    }

    public func gradLogDensity(params: Tensor<Float64>, data: Tensor<Float64>): Tensor<Float64> {
        let vals = grad(logDensity2, (params[0], params[1], data, this))
        var grad_out = Tensor<Float64>(2)
        grad_out[0] = vals[0]
        grad_out[1] = vals[1]
        return grad_out
    }
}

class McmcModule3 <: McmcModule {
    /* Prior distribution for the parameters. */
    var pre1: McmcDist
    var pre2: McmcDist
    var pre3: McmcDist

    /* Likelihood function */
    var ll: (Float64, Float64, Float64, Tensor<Float64>) -> Float64

    init(pre1: McmcDist, pre2: McmcDist, pre3: McmcDist, ll: (Float64, Float64, Float64, Tensor<Float64>) -> Float64) {
        this.pre1 = pre1
        this.pre2 = pre2
        this.pre3 = pre3
        this.ll = ll
    }

    public func numParam(): Int64 {
        return 3
    }

    @differentiable[except: [this, data]]
    func logDensity(param1: Float64, param2: Float64, param3: Float64, data: Tensor<Float64>): Float64 {
        let n = Float64(data.getRows())
        var res: Float64 = 0.0

        res = res + this.pre1.logDensity(param1)
        res = res + this.pre2.logDensity(param2)
        res = res + this.pre3.logDensity(param3)

        var i = 0.0
        while (stopGradient<Float64>(i) < n) {
            i = i + 1.0
            let x = data.subtensor(Int64(i))
            res = res + NormalMcmcDist.staticLogDensity(x[1],
                param1 + param2 * x[0], param3)
            // res = res + this.ll(param1, param2, param3, data.subtensor(Int64(i)))
        }
        return res
    }

    public func logDensity(params: Tensor<Float64>, data: Tensor<Float64>): Float64 {
        return this.logDensity(params[0], params[1], params[2], data)
    }

    public func gradLogDensity(params: Tensor<Float64>, data: Tensor<Float64>): Tensor<Float64> {
        let vals = grad(logDensity3, (params[0], params[1], params[2], data, this))
        var grad_out = Tensor<Float64>(3)
        grad_out[0] = vals[0]
        grad_out[1] = vals[1]
        grad_out[2] = vals[2]
        return grad_out
    }
}

class ModuleParams {
    var draws = 10000
    var warmup = 1000
    var hmc_step_size: Float64 = 0.1
    var hmc_leap_steps = 10

    init(draws: Int64, warmup: Int64, hmc_step_size: Float64, hmc_leap_steps: Int64) {
        this.draws = draws
        this.warmup = warmup
        this.hmc_step_size = hmc_step_size
        this.hmc_leap_steps = hmc_leap_steps
    }
}

func printTensor(s: String, v: Tensor<Float64>) {
     print("${s} ")
     for (i in 0..v.getSize()) {
     	 print("${v[i]} ")
     }
     print("\n")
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
    static func hmc_run(init_val: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule, mcmc_params: ModuleParams, r: Random): Tensor<Float64> {
        //初始参数的数量
        var n_params = init_val.getSize()

        //设置pre_matrix，暂时设为单位矩阵
        var pre_matrix: Tensor<Float64> = eye(n_params)
        var inv_pre_matrix: Tensor<Float64> = eye(n_params)

        //记录accept的数量
        var n_accept: Int64 = 0

        //返回采样记录
        var draws: Tensor<Float64> = Tensor<Float64>(mcmc_params.draws, n_params)

        //当前采样
        var current_draw: Tensor<Float64> = init_val
        var new_draw: Tensor<Float64> = init_val

        var new_mntm:Tensor<Float64> = Tensor<Float64>(n_params)  

        let n_draws = mcmc_params.draws //采样数量
        let n_warmup = mcmc_params.warmup

        let scale: Float64 = mcmc_params.hmc_step_size  //leapfrog的长度
        let steps: Int64 = mcmc_params.hmc_leap_steps   //leapfrog的次数
        // print("scale: ${scale}\n")

        var prev_U: Float64 = -module.logDensity(current_draw, data)  //求势能U
        var prop_U: Float64 = prev_U
        var prev_K: Float64 = 0.0
        var prop_K: Float64 = 0.0


        for(i in 0..(n_draws + n_warmup)) {
            new_mntm = matprod(pre_matrix, randn(r, n_params, 0.0, 1.0).toMatrix()).toTensor()   // SAMPLE RANDOM MOMENTUM new_mntm
	    // printTensor("start_mntm", new_mntm)
            prev_K = matDotProd(new_mntm.toMatrix(), matprod(inv_pre_matrix, new_mntm.toMatrix())) / 2.0
            new_draw = current_draw
            print("${i} ")
    	    printTensor("start_draw", new_draw)

            for(j in 0..steps) {
                var grad_out = module.gradLogDensity(new_draw, data)
                new_mntm = tensorAdd(new_mntm, scaprod(scale / 2.0, grad_out.toMatrix()).toTensor())

		// printTensor("new_mntm", new_mntm)

                // new_draw += scaprod(scale, matprod(inv_pre_matrix, new_mntm)).toTensor()
                new_draw = tensorAdd(new_draw, scaprod(scale, new_mntm.toMatrix()).toTensor())
		// printTensor("new_draw", new_draw)

                grad_out = module.gradLogDensity(new_draw, data)
                new_mntm = tensorAdd(new_mntm, scaprod(scale / 2.0, grad_out.toMatrix()).toTensor())
		// printTensor("new_mntm2", new_mntm)
            }

            // prop_U = -target_prob(new_draw[0], new_draw[1], data, module) //求prop势能U
            prop_U = -module.logDensity(new_draw, data) //求prop势能U

            prop_K =  matDotProd(new_mntm.toMatrix(), matprod(inv_pre_matrix, new_mntm.toMatrix())) / 2.0


            var alpha:Float64 = uniformSample(r)
            var comp_val = min(0.0, - prop_K + prev_K - prop_U + prev_U)
            // print("${prop_K}, ${prop_U}, ${prev_K}, ${prev_U}, ${comp_val}\n")
            if(alpha < pow(E64, comp_val)) { 
                //参数更新
                current_draw = new_draw
                prev_U = prop_U
                prev_K = prop_K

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
        return hmc_run(this.init_val, this.input_data, this.module, this.mcmc_params, r)
    }
}


public func testHmcNorm() {
    var r: Random = Random()
    r.setSeed(10)

    let n_data = 500
    let mu: Float64 = 2.0
    let sigma: Float64 = 1.0

    // Generate input data: normal distribution with mean 2.0 and std 1.0.
    let input_data: Tensor<Float64> = randn(r, n_data, mu, sigma).toMatrix()

    // Plot input data.
    // hist(input_data.transpose().subtensor(0))
    // save("./tests/imgs/mcmc/hmc/norm/data.svg", "svg")
    // clear()

    // Prior for mean: normal distribution with mean 2.0 and std 1.0
    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([2.0, 1.0]))

    // Prior for std: exponential distribution with lambda 2.0
    var pre_2: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))

    // Likelihood function: given data x and current parameters, the
    // likelihood is given by the pdf of normal distribution with params
    // at value x.
    var ll = { param1: Float64, param2: Float64, x: Tensor<Float64> =>
                  return NormalMcmcDist.staticLogDensity(x[0], param1, param2) }

    // Construct module from prior distributions and likelihood function.
    var module: McmcModule = McmcModule2( pre_1, pre_2, ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([4.0, 1.5])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(100, 10, 0.01, 10)

    // Run the HMC algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    plotTrace(draws_out, "hmc/norm")
}


public func testHmcLinear() {

    //生成样本集
	var N = 800
    let beta_0_true = -2.0
    let beta_1_true = 3.0
    let tau_true = 0.5
    let r = Random()
    r.setSeed(1)

    var input_data: Tensor<Float64> = Tensor<Float64>(N, 2)
    for (i in 0..N) {
        input_data[(i, 0)] =  nextUniformFloat64(r, 0.0, 4.0)
        input_data[(i, 1)] =  normalSampleFloat64(r, beta_0_true + beta_1_true * input_data[(i, 0)], tau_true)
    }

    var x: Tensor<Float64> = input_data.transpose().subtensor(0)
    var y: Tensor<Float64> = input_data.transpose().subtensor(1)
    plot(x, y)
    save("./tests/imgs/mcmc/hmc/linear/data.svg", "svg")
    clear()

    // var X: Tensor<Float64>(n) = x  //样本x值
    // var Y: Tensor<Float64>(n) = y  //样本y值

    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   //截距
    var pre_2: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   //斜率
    var pre_3: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))    //波动

    // var y_likelihood: McmcDist = mcmc.normal("y", var1 + var2 * x, tao)

    // var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64 = { x: Tensor<Float64> , params: Tensor<Float64> => return NormalMcmcDist.staticDensity(x[1], Tensor.fromList([params[0] + params[1] * x[0], params[2]])) }
    var ll = { param1: Float64, param2: Float64, param3: Float64, x: Tensor<Float64> =>
        return NormalMcmcDist.staticDensity(x[1], param1 + param2 * x[0], param3) }
   
    // var ll: McmcDist = NormalMcmcDist([pre_1 + pre_2 * x, pre_3])


    var module: McmcModule = McmcModule3(pre_1, pre_2, pre_3, ll)
    // var module: McmcModule = McmcModule(HashMap<String, McmcDist>([("beta_0", var1), ("beta_1", var2), ("tao", tao)]), y_likelihood )

    
    //设置采样参数：采样起点(init_val), 模型参数(ModuleParams)
    var init_val: Tensor<Float64> = Tensor.fromList([-2.0, 1.0, 1.0])

    var mcmc_params: ModuleParams = ModuleParams(100, 10, 0.01, 10)

    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    // print("${draws_out.dims}\n")

    plotTrace(draws_out, "hmc/linear")

}