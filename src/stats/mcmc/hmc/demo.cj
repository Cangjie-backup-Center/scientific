package stats.mcmc.hmc
from std import math.*
from std import time.*

import stats.continuous.uniformSample
import linear.*
import matplot.*
import stats.mcmc.plotTrace
import utils.AssertionException

import stats.mcmc.*
// import stats.mcmc.plotTrace
// import stats.mcmc.plotAcf
// import stats.mcmc.ess
// import stats.mcmc.mmd
// import stats.mcmc.plotMmd_linear
// import stats.mcmc.readDataIris

public interface Likelihood {
    func eval(param1: Float64, param2: Float64, param3: Float64, data: Tensor<Float64>): Float64
}

class McmcModule<T> where T <: Likelihood {
    /* Prior distribution for the parameters. */
    var pre1: McmcDist
    var pre2: McmcDist
    var pre3: McmcDist

    /* Likelihood function */
    var ll: T

    init(pre1: McmcDist, pre2: McmcDist, pre3: McmcDist, ll: T) {
        this.pre1 = pre1
        this.pre2 = pre2
        this.pre3 = pre3
        this.ll = ll
    }

    public func numParam(): Int64 {
        return 3
    }

    @differentiable[except: [this, data, n]]
    func logDensity(param1: Float64, param2: Float64, param3: Float64, data: Array<Tensor<Float64>>, n: Int64): Float64 {
        let n = Float64(n)  // Compiler crashes if this is replaced by data.size()
        var res: Float64 = 0.0

        res = res + this.pre1.logDensity(param1)
        res = res + this.pre2.logDensity(param2)
        res = res + this.pre3.logDensity(param3)
        var i = 0.0
        while (stopGradient<Float64>(i) < n) {
            let x = data[Int64(i)]
            // res = res + NormalMcmcDist.staticLogDensity(x[1],
            //     param1 + param2 * x[0], param3)
            res = res + this.ll.eval(param1, param2, param3, x)
            i = i + 1.0
        }
        return res
    }

    public func logDensity(params: Tensor<Float64>, data: Array<Tensor<Float64>>): Float64 {
        return this.logDensity(params[0], params[1], params[2], data, data.size())
    }

    public func gradLogDensity(params: Tensor<Float64>, data: Array<Tensor<Float64>>): Tensor<Float64> {
        let vals = grad(logDensity<T>, (params[0], params[1], params[2], data, data.size(), this))
        var grad_out = Tensor<Float64>(3)
        grad_out[0] = vals[0]
        grad_out[1] = vals[1]
        grad_out[2] = vals[2]
        return grad_out
    }
}

@differentiable[except: [data, n, module]]
func logDensity<T>(param1: Float64, param2: Float64, param3: Float64, data: Array<Tensor<Float64>>, n: Int64, module: McmcModule<T>) where T <: Likelihood {
    return module.logDensity(param1, param2, param3, data, n)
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

class McmcSample<T> where T <: Likelihood {
    var module: McmcModule<T>
    var init_val: Tensor<Float64>
    var input_data: Array<Tensor<Float64>>
    var mcmc_params: ModuleParams

    init(module: McmcModule<T>, init_val: Tensor<Float64>, input_data: Array<Tensor<Float64>>, mcmc_params: ModuleParams) {
        this.module = module
        this.init_val = init_val
        this.input_data = input_data
        this.mcmc_params = mcmc_params
    }

    //采样过程
    func run(r: Random): Tensor<Float64> {
        //初始参数的数量
        var n_params = this.init_val.getSize()

        //设置pre_matrix，暂时设为单位矩阵
        var pre_matrix: Tensor<Float64> = eye(n_params)
        var inv_pre_matrix: Tensor<Float64> = eye(n_params)

        //记录accept的数量
        var n_accept: Int64 = 0

        //返回采样记录
        var draws: Tensor<Float64> = Tensor<Float64>(this.mcmc_params.draws, n_params)

        //当前采样
        var current_draw: Tensor<Float64> = init_val
        var new_draw: Tensor<Float64> = init_val

        var new_mntm:Tensor<Float64> = Tensor<Float64>(n_params)  

        let n_draws = mcmc_params.draws //采样数量
        let n_warmup = mcmc_params.warmup

        let scale: Float64 = mcmc_params.hmc_step_size  //leapfrog的长度
        let steps: Int64 = mcmc_params.hmc_leap_steps   //leapfrog的次数
        // print("scale: ${scale}\n")

        var prev_U: Float64 = -module.logDensity(current_draw, this.input_data)  //求势能U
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
                var grad_out = module.gradLogDensity(new_draw, this.input_data)
                new_mntm = tensorAdd(new_mntm, scaprod(scale / 2.0, grad_out.toMatrix()).toTensor())

		// printTensor("new_mntm", new_mntm)

                // new_draw += scaprod(scale, matprod(inv_pre_matrix, new_mntm)).toTensor()
                new_draw = tensorAdd(new_draw, scaprod(scale, new_mntm.toMatrix()).toTensor())
		// printTensor("new_draw", new_draw)

                grad_out = module.gradLogDensity(new_draw, this.input_data)
                new_mntm = tensorAdd(new_mntm, scaprod(scale / 2.0, grad_out.toMatrix()).toTensor())
		// printTensor("new_mntm2", new_mntm)
            }

            // prop_U = -target_prob(new_draw[0], new_draw[1], data, module) //求prop势能U
            prop_U = -module.logDensity(new_draw, this.input_data) //求prop势能U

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
}

record NormLikelihood <: Likelihood {
    @differentiable[except: [this, x]]
    public func eval(param1: Float64, param2: Float64, param3: Float64, x: Tensor<Float64>): Float64 {
        return NormalMcmcDist.staticLogDensity(x[0], param1, param2)
    }
}

public func testHmcNorm() {
    var r: Random = Random()
    r.setSeed(10)

    let N = 500
    let mu: Float64 = 2.0
    let sigma: Float64 = 1.0

    // Generate input data: normal distribution with mean 2.0 and std 1.0.
    let input_data_tensor: Tensor<Float64> = randn(r, N, mu, sigma).toMatrix()
    let input_data = Array<Tensor<Float64>>(N, item: Tensor<Float64>(1))
    for (i in 0..N) {
        input_data[i] = Tensor<Float64>(1)  // Construct separate tensor for each i
        input_data[i][0] =  input_data_tensor[(i, 0)]
    }

    // Plot input data.
    // hist(input_data.transpose().subtensor(0))
    // save("./tests/imgs/mcmc/hmc/norm/data.svg", "svg")
    // clear()

    // Prior for mean: normal distribution with mean 2.0 and std 1.0
    var pre_1: McmcDist = NormalMcmcDist(2.0, 1.0)

    // Prior for std: exponential distribution with lambda 2.0
    var pre_2: McmcDist = ExponentialMcmcDist(2.0)

    // Trivial
    var pre_3: McmcDist = McmcDist()

    // Likelihood function: given data x and current parameters, the
    // likelihood is given by the pdf of normal distribution with params
    // at value x.
    var ll = NormLikelihood()

    // Construct module from prior distributions and likelihood function.
    var module: McmcModule<NormLikelihood> = McmcModule<NormLikelihood>(pre_1, pre_2, pre_3, ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([4.0, 1.5, 0.0])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(100, 10, 0.01, 10)

    // Run the HMC algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    plotTrace(draws_out, "hmc/norm")

    plotAcf(draws_out, 100, "hmc/norm")

}

record LinearLikelihood <: Likelihood {
    @differentiable [except: [this, x]]
    public func eval(param1: Float64, param2: Float64, param3: Float64, x: Tensor<Float64>) {
        return NormalMcmcDist.staticLogDensity(x[1], param1 + param2 * x[0], param3)
    }
}

public func testHmcLinear() {

    //生成样本集
	var N = 800
    let beta_0_true = -2.0
    let beta_1_true = 3.0
    let tau_true = 0.5
    let r = Random()
    r.setSeed(10)

    var input_data: Array<Tensor<Float64>> = Array<Tensor<Float64>>(N, item: Tensor<Float64>(2))
    for (i in 0..N) {
        input_data[i] = Tensor<Float64>(2)  // Construct separate tensor for each i
        input_data[i][0] =  nextUniformFloat64(r, 0.0, 4.0)
        input_data[i][1] =  normalSampleFloat64(r, beta_0_true + beta_1_true * input_data[i][0], tau_true)
    }

    // var x: Tensor<Float64> = input_data.transpose().subtensor(0)
    // var y: Tensor<Float64> = input_data.transpose().subtensor(1)
    // plot(x, y)
    // save("./tests/imgs/mcmc/hmc/linear/data.svg", "svg")
    // clear()

    // var X: Tensor<Float64>(n) = x  //样本x值
    // var Y: Tensor<Float64>(n) = y  //样本y值

    var pre_1: McmcDist = NormalMcmcDist(0.0, 1.0)   //截距
    var pre_2: McmcDist = NormalMcmcDist(0.0, 1.0)   //斜率
    var pre_3: McmcDist = ExponentialMcmcDist(2.0)    //波动

    // var y_likelihood: McmcDist = mcmc.normal("y", var1 + var2 * x, tau)

    // var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64 = { x: Tensor<Float64> , params: Tensor<Float64> => return NormalMcmcDist.staticDensity(x[1], Tensor.fromList([params[0] + params[1] * x[0], params[2]])) }
    var ll = LinearLikelihood()
   
    // var ll: McmcDist = NormalMcmcDist([pre_1 + pre_2 * x, pre_3])


    var module: McmcModule<LinearLikelihood> = McmcModule<LinearLikelihood>(pre_1, pre_2, pre_3, ll)
    // var module: McmcModule = McmcModule(HashMap<String, McmcDist>([("beta_0", var1), ("beta_1", var2), ("tao", tao)]), y_likelihood )

    
    //设置采样参数：采样起点(init_val), 模型参数(ModuleParams)
    var init_val: Tensor<Float64> = Tensor.fromList([0.0, 1.0, 2.0])

    // This test shows the gradient with respect to prior is not actually computed.
    let prior_grad = grad(logDensity<LinearLikelihood>, (-2.0, 1.0, 1.0, input_data, 0, module))
    print("${prior_grad[0]} ${prior_grad[1]} ${prior_grad[2]}\n")

    var mcmc_params: ModuleParams = ModuleParams(100, 10, 0.01, 10)

    let time_pre = Time.now()
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    //时间消耗是不是应该用个返回结果class封装起来
    print("hmc linear sample cost time(s): ${Time.since(time_pre).seconds()}\n")

    // print("${draws_out.dims}\n")

    plotTrace(draws_out, "hmc/linear")

    plotAcf(draws_out, 100, "hmc/linear")

    plotMmd_linear(draws_out, beta_0_true, beta_1_true, tau_true, "hmc/linear", r)
}


public func testHmcLogistics() {

    /*
	var N = 1000
    let mean_0_true = 2.0
    let mean_1_true = -3.0
    let tau_0_true  = 3.0
    let tau_1_true  = 2.0
    let r = Random()
    r.setSeed(1)


    var input_data_1: Tensor<Float64> = Tensor<Float64>(N, 2)
    for (i in 0..N) {
        input_data_1[(i, 0)] =  nextUniformFloat64(r, 0.0, 4.0)
        input_data_1[(i, 1)] =  normalSampleFloat64(r, mean_0_true * input_data_1[(i, 0)], tau_0_true)
    }

    var input_data_2: Tensor<Float64> = Tensor<Float64>(N, 2)
    for (i in 0..N) {
        input_data_2[(i, 0)] =  nextUniformFloat64(r, -4.0, 0.0)
        input_data_2[(i, 1)] =  normalSampleFloat64(r, mean_1_true * input_data_2[(i, 0)], tau_1_true)
    }

    // //test multiNormSample
    // let mean = Tensor<Float64>.fromList([2.0, 1.0])
    // let std  = Tensor<Float64>.fromList([2.0, 0.0, 1.0])
    // var multiNorm = Tensor<Float64>(2)
    // for(i in 0..100) {
    //     multiNorm = multiNormSample(2, mean, std)
    //     print("multiNormSample: ${multiNorm[0]}, ${multiNorm[1]}\n")
    // }

    
    var x1: Tensor<Float64> = input_data_1.transpose().subtensor(0)
    var y1: Tensor<Float64> = input_data_1.transpose().subtensor(1)
    plot(x1, y1, line_spec: "Point")

    var x2: Tensor<Float64> = input_data_2.transpose().subtensor(0)
    var y2: Tensor<Float64> = input_data_2.transpose().subtensor(1)
    plot(x2, y2, line_spec: "Point")
    save("./tests/imgs/mcmc/hmc/logistics/data.svg", "svg")
    clear()
    */

    //读取数据data:100*5
    let input_data = readDataIris("/home/xiongjing/scientific/src/stats/mcmc/iris.txt")
    var r: Random = Random()
    r.setSeed(10)

    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   //截距
    var pre_2: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   
    var pre_3: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   
    var pre_4: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))  
    var pre_5: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))  


    var ll = { x: Tensor<Float64>, param1: Float64, param2: Float64, param3: Float64 => return NormalMcmcDist.staticDensity(x[1], param1 + param2 * x[0], param3) }


    var module: McmcModule = McmcModule( [pre_1, pre_2, pre_3, pre_4, pre_5], ll)
  

    var init_val: Tensor<Float64> = Tensor.fromList([0.0, 0.0, 0.0, 0.0, 0.0])

    var mcmc_params: ModuleParams = ModuleParams(10000, 1000, 0.02, 20)

    let time_pre = Time.now()
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    //时间消耗是不是应该用个返回结果class封装起来
    print("hmc Logistics sample cost time(s): ${Time.since(time_pre).seconds()}\n")

    plotTrace(draws_out, "hmc/logistics")

    plotAcf(draws_out, 100, "hmc/logistics")

    // plotMmd_linear(draws_out, beta_0_true, beta_1_true, tau_true, "hmc/logistics", r)
}