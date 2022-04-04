package stats.mcmc.hmc
from std import math.*

import stats.continuous.uniformSample
import linear.*
import matplot.*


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
    var hmc_step_size: Float64 = 0.1
    var hmc_leap_steps = 10

    init(draws: Int64, warmup: Int64, hmc_step_size: Float64, hmc_leap_steps: Int64) {
        this.draws = draws
        this.warmup = warmup
        this.hmc_step_size = hmc_step_size
        this.hmc_leap_steps = hmc_leap_steps
    }

}


@differentiable[except: [data, module]]
func ll_dens_grad_2(param1: Float64, param2: Float64, data: Tensor<Float64>, module: McmcModule):Float64 {

    // let params = Tensor.fromList([mu, std])
    let x: Tensor<Float64> = data
    let n = Float64(x.getRows())
    var res: Float64 = 0.0
    // print("ll- rows: ${n}\n")
    
    var i = 0.0
    while(stopGradient<Float64>(i) < n) {
        i = i + 1.0
        var temp = NormalMcmcDist.staticLogDensity(x.subtensor(Int64(i))[0],
            param1, param2)
        res = res + temp
    }

    return res
}

@differentiable[except: [data, module]]
func ll_dens_grad_3(param1: Float64, param2: Float64, param3: Float64, data: Tensor<Float64>, module: McmcModule):Float64 {

    // let params = Tensor.fromList([mu, std])
    let x: Tensor<Float64> = data
    let n = Float64(x.getRows())
    var res: Float64 = 0.0
    
    var i = 0.0
    while(stopGradient<Float64>(i) < n) {
        i = i + 1.0
        var temp = NormalMcmcDist.staticLogDensity(x.subtensor(Int64(i))[1],
            param1 + param2 * x.subtensor(Int64(i))[0], param3)
        res = res + temp
    }

    return res
}

//计算似然
func likelihood_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {
    if(params.getSize() == 2){
        return ll_dens_grad_2(params[0], params[1], data, module)
    }
    if(params.getSize() == 3){
        return ll_dens_grad_3(params[0], params[1], params[2], data, module)
    }
    return NaN64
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

        var temp: Float64 = pre[i].logDensity(x)
        res += temp
    }

    return res
}


func mntm_update_fn(params: Tensor<Float64>, mntm: Tensor<Float64>, data: Tensor<Float64>, step_size: Float64, module: McmcModule): Tensor<Float64> {

    let n = params.getSize()

    let grad_out: Tensor<Float64> = Tensor<Float64>(n)

    // let gradTuple = valWithGrad(likelihood_dens, (params[0], params[1], data, module))[1]

    if(params.getSize() == 2) {
        let product_valWithGrad = valWithGrad(ll_dens_grad_2, (params[0], params[1], data, module))
        let (product_res, product_grad) = product_valWithGrad
        grad_out[0] = product_grad[0]
        grad_out[1] = product_grad[1]
        print("Gradient: ${product_grad[0]} ${product_grad[1]}\n")
    }
    
    if(params.getSize() == 3) {
        let product_valWithGrad = valWithGrad(ll_dens_grad_3, (params[0], params[1], params[2], data, module))
        let (product_res, product_grad) = product_valWithGrad
        // for(i in 0..n) {
        //     grad_out[i] = product_grad[i]    //元组的index只能为整型，不能为变量
        // }
        grad_out[0] = product_grad[0]
        grad_out[1] = product_grad[1]
        grad_out[2] = product_grad[2]
    }

    return tensorAdd(mntm, scaprod(step_size / 2.0, grad_out.toMatrix()).toTensor())

}

//后验密度函数的log
func log_target_dens(params: Tensor<Float64>, data: Tensor<Float64>, module: McmcModule): Float64 {

    // return likelihood_dens(params[0], params[1], data, module) + prior_dens(params, data, module)
    return likelihood_dens(params, data, module) + prior_dens(params, data, module)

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
    static func hmc_run(init_val: Tensor<Float64>, target_prob: (Tensor<Float64>, Tensor<Float64>, McmcModule) -> Float64, data: Tensor<Float64>, module: McmcModule, mcmc_params: ModuleParams, r: Random): Tensor<Float64> {
        //初始参数的数量
        var n_params = init_val.getSize()

        // print("init_val:\n")
        // for(i in 0..n_params) {
        //     print("${init_val[i]} ")
        // }
        // print("\n")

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

        var prev_U: Float64 = -target_prob(current_draw, data, module)  //求势能U
        var prop_U: Float64 = prev_U
        var prev_K: Float64 = 0.0
        var prop_K: Float64 = 0.0


        for(i in 0..(n_draws + n_warmup)) {
            new_mntm = matprod(pre_matrix, randn(r, n_params, 0.0, 1.0).toMatrix()).toTensor()   // SAMPLE RANDOM MOMENTUM new_mntm
	    printTensor("start_mntm", new_mntm)
            prev_K = matDotProd(new_mntm.toMatrix(), matprod(inv_pre_matrix, new_mntm.toMatrix())) / 2.0
            new_draw = current_draw
	    printTensor("start_draw", new_draw)

            for(j in 0..steps) {
                new_mntm = mntm_update_fn(new_draw, new_mntm, data, scale, module)  // half-step
		printTensor("new_mntm", new_mntm)

                // new_draw += scaprod(scale, matprod(inv_pre_matrix, new_mntm)).toTensor()
                new_draw = tensorAdd(new_draw, scaprod(scale, new_mntm.toMatrix()).toTensor())
		printTensor("new_draw", new_draw)

                new_mntm = mntm_update_fn(new_draw, new_mntm, data, scale, module)  // half-step
		printTensor("new_mntm2", new_mntm)
            }

            // prop_U = -likelihood_dens(new_draw[0], new_draw[1], data, module) //求prop势能U
            prop_U = -likelihood_dens(new_draw, data, module) //求prop势能U

            prop_K =  matDotProd(new_mntm.toMatrix(), matprod(inv_pre_matrix, new_mntm.toMatrix())) / 2.0

            
            // if(i % 100 == 0) {
            //     for(j in 0..n_params) {
            //         print("${current_draw[j]}, ")
            //     }
            //     print("\n")
            // }

            var alpha:Float64 = uniformSample(r)
            var comp_val = min(0.0, - prop_K + prev_K - prop_U + prev_U)
            print("${prop_K}, ${prop_U}, ${prev_K}, ${prev_U}, ${comp_val}\n")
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
        return hmc_run(this.init_val, log_target_dens, this.input_data, this.module, this.mcmc_params, r)
    }
}


func plotTrace(draws: Tensor<Float64>, path: String) {
    let trace: Tensor<Float64> = draws.transpose()
    let n = trace.getRows()
    for(i in 0..n) {
        let res = trace.subtensor(i)
        for(j in 0..res.getSize()) {
            print("res: ${res[j]}\n")
        }
        // plot(res)
        // save("./tests/imgs/mcmc/hmc/${path}/histogram_${i}.svg", "svg")
        // clear()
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
    var ll = { x: Tensor<Float64>, param1: Float64, param2: Float64, param3: Float64 =>
                  return NormalMcmcDist.staticLogDensity(x[1], param1 + param2 * x[0], param3) }

    // Construct module from prior distributions and likelihood function.
    var module: McmcModule = McmcModule( [pre_1, pre_2], ll)

    // Initial value of the random walk.
    var init_val: Tensor<Float64> = Tensor.fromList([4.0, 1.5])

    // Parameters of Metropolis algorithm.
    var mcmc_params: ModuleParams = ModuleParams(100, 10, 0.01, 10)

    // Run the HMC algorithm.
    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    plotTrace(draws_out, "norm")
}

/*
public func testHmcLinear() {

    //生成样本集
	var N = 300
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
    var pre_3: McmcDist = GammaMcmcDist(Tensor.fromList([2.0, 1.0]))    //波动

    // var y_likelihood: McmcDist = mcmc.normal("y", var1 + var2 * x, tao)

    // var ll: (Tensor<Float64>, Tensor<Float64>) -> Float64 = { x: Tensor<Float64> , params: Tensor<Float64> => return NormalMcmcDist.staticDensity(x[1], Tensor.fromList([params[0] + params[1] * x[0], params[2]])) }
    var ll = { x: Tensor<Float64>, param1: Float64, param2: Float64, param3: Float64 => return NormalMcmcDist.staticDensity(x[1], param1 + param2 * x[0], param3) }
   
    // var ll: McmcDist = NormalMcmcDist([pre_1 + pre_2 * x, pre_3])


    var module: McmcModule = McmcModule( [pre_1, pre_2, pre_3], ll)
    // var module: McmcModule = McmcModule(HashMap<String, McmcDist>([("beta_0", var1), ("beta_1", var2), ("tao", tao)]), y_likelihood )

    
    //设置采样参数：采样起点(init_val), 模型参数(ModuleParams)
    var init_val: Tensor<Float64> = Tensor.fromList([-2.0, 1.0, 1.0])

    var mcmc_params: ModuleParams = ModuleParams(1000, 100, 0.1, 10)

    var draws_out: Tensor<Float64> = McmcSample(module, init_val, input_data, mcmc_params).run(r)

    // print("${draws_out.dims}\n")

    plotTrace(draws_out, "linear")

}
*/

// public func testMcmcPoisson() {
//     //生成样本集
// 	let N = 500
//     let true_lambda: Float64 = 5.0
//     let r = Random()
//     r.setSeed(10)

//     let data: Tensor<Float64> = Tensor<Float64>(N, 1)
//     for(i in 0..N) {
//         data[(i, 0)] = Float64(poissonSample(r, true_lambda))
//     }
//     hist(data.transpose().subtensor(0))
//     save("./tests/imgs/mcmc/poisson/data.svg", "svg")
//     clear()

//     var pre_1: McmcDist = ExponentialMcmcDist(Tensor.fromList([2.0]))
//     var ll = { x: Tensor<Float64> , params: Tensor<Float64> => return PoissonMcmcDist.staticDensity(x[0], params)}

//     var module: McmcModule = McmcModule( [pre_1], ll)

//     //设置采样参数：采样起点(init_val), 模型参数(ModuleParams)
//     var init_val: Tensor<Float64> = Tensor.fromList([1.0])
//     var mcmc_params: ModuleParams = ModuleParams(1, 10000, 100, 0.5, r)

//     var draws_out: Tensor<Float64> = McmcSample(module, init_val, data, mcmc_params).run(r)

//     plotTrace(draws_out, "poisson")
// }