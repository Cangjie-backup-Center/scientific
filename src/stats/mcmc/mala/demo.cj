package stats.mcmc.mala
from std import math.*

import stats.continuous.uniformSample
import linear.*
import matplot.*
import stats.mcmc.*


class McmcModule {

    var pre: Array<McmcDist>
    // var ll: (Tensor<Float64>, Float64, Float64) -> Float64
    var ll: (Tensor<Float64>, Float64, Float64, Float64) -> Float64

    init(a: Array<McmcDist>, b: (Tensor<Float64>, Float64, Float64, Float64) -> Float64) {
        this.pre = a
        this.ll = b
    }
}


class ModuleParams {

    var draws = 10000
    var warmup = 1000
    var step_size: Float64 = 0.1
    var step_num = 10

    init(draws: Int64, warmup: Int64, step_size: Float64, step_num: Int64) {
        this.draws = draws
        this.warmup = warmup
        this.step_size = step_size
        this.step_num = step_num 
    }

}

@differentiable[except: [data, module]]
func post_dens_grad_1(param1: Float64, data: Tensor<Float64>, module: McmcModule):Float64 {

    let x: Tensor<Float64> = data
    let n = Float64(x.getRows())
    var res: Float64 = 0.0

    //compute prior
    let pre: Array<McmcDist> = module.pre
    // let num = pre.size()
    // if(Float64(num) != 1.0) {
    //     throw IllegalArgumentException("prior_dens: pre_dist size incompatible with params size")
    // }

    res = res + pre[Int64(0.0)].logDensity(param1)
    
    //compute likelihood
    var i = 0.0
    while(stopGradient<Float64>(i) < n) {
        //暂时似然函数都设置为静态函数
        var temp = ExponentialMcmcDist.staticLogDensity(x.subtensor(Int64(i))[0],
            param1)
        res = res + temp
        i = i + 1.0
    }

    return res
}


@differentiable[except: [data, module]]
func post_dens_grad_2(param1: Float64, param2: Float64, data: Tensor<Float64>, module: McmcModule):Float64 {

    let x: Tensor<Float64> = data
    let n = Float64(x.getRows())
    var res: Float64 = 0.0

    //compute prior
    let pre: Array<McmcDist> = module.pre
    // let num = pre.size()
    // if(Float64(num) != 2.0) {
    //     throw IllegalArgumentException("prior_dens: pre_dist size incompatible with params size")
    // }

    res = res + pre[Int64(0.0)].logDensity(param1)
    res = res + pre[Int64(1.0)].logDensity(param2)
    
    var i = 0.0
    while(stopGradient<Float64>(i) < n) {

        var temp = NormalMcmcDist.staticLogDensity(x.subtensor(Int64(i))[0],
            param1, param2)
        res = res + temp
        i = i + 1.0
    }

    return res
}


@differentiable[except: [data, module]]
func post_dens_grad_3(param1: Float64, param2: Float64, param3: Float64, data: Tensor<Float64>, module: McmcModule):Float64 {

    // let params = Tensor.fromList([mu, std])
    let x: Tensor<Float64> = data
    let n = Float64(x.getRows())
    var res: Float64 = 0.0

    
    //compute prior
    let pre: Array<McmcDist> = module.pre
    // let num: Int64 = pre.size()
    // if(num != 3) {
    //     throw IllegalArgumentException("prior_dens: pre_dist size incompatible with params size")
    // }
    
    res = res + pre[Int64(0.0)].logDensity(param1)
    res = res + pre[Int64(1.0)].logDensity(param2)
    res = res + pre[Int64(2.0)].logDensity(param3)

    //compute likelihood
    var i = 0.0
    while(stopGradient<Float64>(i) < n) {

        var temp = NormalMcmcDist.staticLogDensity(x.subtensor(Int64(i))[1],
            param1 + param2 * x.subtensor(Int64(i))[0], param3)
        res = res + temp
        i = i + 1.0
    }

    return res
}

//暂定为求sigma为单位阵的多元正态分布的pdf，需要实现求det行列式
func multinorm(x: Tensor<Float64>, mu: Tensor<Float64>, step_size: Float64, sigma: Tensor<Float64>): Float64 {
    let n = x.getSize()

    var const_term = - 0.5 * Float64(n) * log(2.0 * PI64)

    var res = const_term - 0.5 * (log(pow(step_size, 2.0*Float64(n))) + matprod(matprod(tensorMinus(x, mu).toMatrix().transpose(), 
            scaprod(1.0 / step_size / step_size, sigma)), tensorMinus(x, mu).toMatrix())[(0,0)])

    return res
}   

func params_update_fn(params: Tensor<Float64>, data: Tensor<Float64>, step_size: Float64, pre_matrix: Tensor<Float64>, module: McmcModule): Tensor<Float64> {

    let n = params.getSize()

    let grad_out: Tensor<Float64> = Tensor<Float64>(n)

    // let gradTuple = valWithGrad(likelihood_dens, (params[0], params[1], data, module))[1]

    if(params.getSize() == 1) {
        let product_grad = grad(post_dens_grad_1, (params[0], data, module))
        grad_out[0] = product_grad
        // print("Gradient: ${product_grad}\n")
    }

    if(params.getSize() == 2) {
        let product_grad = grad(post_dens_grad_2, (params[0], params[1], data, module))
        grad_out[0] = product_grad[0]
        grad_out[1] = product_grad[1]
        // print("Gradient: ${product_grad[0]} ${product_grad[1]}\n")
    }
    
    if(params.getSize() == 3) {
        let product_grad = grad(post_dens_grad_3, (params[0], params[1], params[2], data, module))
        grad_out[0] = product_grad[0]
        grad_out[1] = product_grad[1]
        grad_out[2] = product_grad[2]
        // print("Gradient: ${product_grad[0]} ${product_grad[1]} ${product_grad[2]}\n")
    }

    return tensorAdd(params, scaprod(step_size * step_size / 2.0, matprod(pre_matrix, grad_out.toMatrix())).toTensor())

}

func prop_adjustment(current_draw: Tensor<Float64>, new_draw: Tensor<Float64>, step_size: Float64, pre_matrix: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {
    var res = 0.0
    
    let new_mean: Tensor<Float64> = params_update_fn(new_draw, data, step_size, pre_matrix, module) 
    let current_mean: Tensor<Float64> = params_update_fn(current_draw, data, step_size, pre_matrix, module)

    res = multinorm(current_draw, new_mean, step_size, pre_matrix) - multinorm(new_draw, current_mean, step_size, pre_matrix)

    // print("adj res: ${res}\n")
    return res
}



//后验密度函数的log
func log_target_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {

    // return likelihood_dens(params[0], params[1], data, module) + prior_dens(params, data, module)
    if(params.getSize() == 1) {
        return post_dens_grad_1(params[0], data, module)
    }
    if(params.getSize() == 2) {
        return post_dens_grad_2(params[0], params[1], data, module)
    }
    if(params.getSize() == 3) {
        return post_dens_grad_3(params[0], params[1], params[2], data, module)
    }

    return NaN64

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
    static func mala_run(init_val: Tensor<Float64>, target_prob: (Tensor<Float64>, Tensor<Float64>, McmcModule) -> Float64, data: Tensor<Float64>, module: McmcModule, mcmc_params: ModuleParams, r: Random): Tensor<Float64> {
        //初始参数的数量
        var n_params = init_val.getSize()

        //设置pre_matrix，暂时设为单位矩阵
        var pre_matrix: Tensor<Float64> = eye(n_params)
        var de_pre_matrix: Tensor<Float64> = eye(n_params) //de_pre_matrix是pre_matrix的cholesky分解下三角矩阵

        //记录accept的数量
        var n_accept: Int64 = 0

        //返回采样记录
        var draws: Tensor<Float64> = Tensor<Float64>(mcmc_params.draws, n_params)

        //当前采样
        var current_draw: Tensor<Float64> = init_val
        var new_draw: Tensor<Float64> = init_val

        let n_draws = mcmc_params.draws //sample num
        let n_warmup = mcmc_params.warmup

        let step_size: Float64 = mcmc_params.step_size 

        var current_val: Float64 = -target_prob(current_draw, data, module)  //current post value
        var new_val: Float64 = current_val
        print("new_val ${new_val}\n")

        for(i in 0..(n_draws + n_warmup)) {
            new_draw = tensorAdd(params_update_fn(current_draw, data, step_size, pre_matrix, module), 
                        matprod(scaprod(step_size, de_pre_matrix), randn(r, n_params, 0.0, 1.0).toMatrix()).toTensor()
                        )
            
            new_val = -target_prob(new_draw, data, module) //new post value
            // print("new_val ${new_val}\n")
            // printTensor(new_draw)

            var alpha:Float64 = uniformSample(r)

            var comp_val = min(0.0, new_val - current_val + prop_adjustment(current_draw, new_draw, step_size, pre_matrix, data, module))

            // print("comp_val ${comp_val}\n")
            if(alpha < pow(E64, comp_val)) { 
                //参数更新
                current_draw = new_draw
                current_val = new_val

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
        return mala_run(this.init_val, log_target_dens, this.input_data, this.module, this.mcmc_params, r)
    }
}


public func testMalaNorm() {
    var r: Random = Random()
    r.setSeed(10)

    let n_data = 500
    let mu: Float64 = 2.0
    let sigma: Float64 = 1.0

    // Generate input data: normal distribution with mean 2.0 and std 1.0.
    let input_data: Tensor<Float64> = randn(r, n_data, mu, sigma).toMatrix()

    // Plot input data.
    hist(input_data.transpose().subtensor(0))
    save("./tests/imgs/mcmc/mala/norm/data.svg", "svg")
    clear()

    // Prior for mean: normal distribution with mean 2.0 and std 1.0
    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([2.0, 1.0]))

    // Prior for std: exponential distribution with lambda 2.0
    var pre_2: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))

    // Likelihood function: given data x and current parameters, the
    // likelihood is given by the pdf of normal distribution with params
    // at value x.
    var ll = { x: Tensor<Float64>, param1: Float64, param2: Float64, param3: Float64 =>
                  return NormalMcmcDist.staticLogDensity(x[1], param1 + param2 * x[0], param3) }

    // Construct module from prior distributions and likelihood function.
    var module: McmcModule = McmcModule( [pre_1, pre_2], ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([4.0, 1.5])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.1, 10)

    // Run the HMC algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    // print("${draws_out.dims}")
    plotTrace(draws_out, "mala/norm")

    plotAcf(draws_out, 100, "mala/norm")
}



public func testMalaLinear() {

    //生成样本集
	var N = 500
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
    plot(x, y, line_spec: "Point")
    save("./tests/imgs/mcmc/mala/linear/data.svg", "svg")
    clear()

    // var X: Tensor<Float64>(n) = x  //样本x值
    // var Y: Tensor<Float64>(n) = y  //样本y值

    var pre_1: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   //截距
    var pre_2: McmcDist = NormalMcmcDist(Tensor.fromList([0.0, 1.0]))   //斜率
    var pre_3: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))    //波动

    // var y_likelihood: McmcDist = mcmc.normal("y", var1 + var2 * x, tao)

    // var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64 = { x: Tensor<Float64> , params: Tensor<Float64> => return NormalMcmcDist.staticDensity(x[1], Tensor.fromList([params[0] + params[1] * x[0], params[2]])) }
    var ll = { x: Tensor<Float64>, param1: Float64, param2: Float64, param3: Float64 => return NormalMcmcDist.staticDensity(x[1], param1 + param2 * x[0], param3) }
   
    // var ll: McmcDist = NormalMcmcDist([pre_1 + pre_2 * x, pre_3])


    var module: McmcModule = McmcModule( [pre_1, pre_2, pre_3], ll)
    // var module: McmcModule = McmcModule(HashMap<String, McmcDist>([("beta_0", var1), ("beta_1", var2), ("tao", tao)]), y_likelihood )

    
    //设置采样参数：采样起点(init_val), 模型参数(ModuleParams)
    var init_val: Tensor<Float64> = Tensor.fromList([0.0, 1.0, 2.0])

    // var mcmc_params: ModuleParams = ModuleParams(10000, 1000, 0.01, 10)  适合norm
    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.001, 10) 

    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    // print("${draws_out.dims}\n")

    plotTrace(draws_out, "mala/linear")

}