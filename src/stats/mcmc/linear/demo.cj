package stats.mcmc.linear

import linear.linspace
import linear.randn
import linear.Tensor
import stats.random.Random
import stats.normal.normalSampleFloat64
import stats.continuous.gamSample
import stats.continuous.nextUniformFloat64
import matplot.*

from std import collection.*
from std import math.*

external func testLinear() {

	// //生成样本集
	// var N = 100
	// let alpha = 2.5
	// let beta = 0.9

	// let m1 = Random()
	// m1.setSeed(1)
	// let eps = randn(m1, N, 0.0, 0.5)

	// let m2 = Random()
	// m2.setSeed(10)
	// let x = randn(m2, N, 10.0, 1.0)

	// let y = Tensor<Float64>(N)
	// for(i in 0..N) {
	// 	y[i] = alpha + beta * x[i] + eps[i]
	// }

	// plot(x, y, line_spec:"-o")
	// title("Linear regression")
	// save("./tests/imgs/mcmc/Linear_regression.svg", "svg")

	// clear()

	//生成样本集
	var N1 = 100
  let beta_0_true = -1.0
  let beta_1_true = 2.0
  let tau_true = 1.0
	let r = Random()
	r.setSeed(1)

	let x = Tensor<Float64>(N1)
	let y = Tensor<Float64>(N1)
  for (i in 0..N1) {
    x[i] =  nextUniformFloat64(r, 0.0, 4.0)
  	y[i] =  normalSampleFloat64(r, beta_0_true + beta_1_true * x[i], 1.0 / sqrt(tau_true))
  }


	plot(x, y, line_spec:"-o")
	title("Linear regression sample set")
	save("./tests/imgs/mcmc/linearRegression_sampleSet.svg", "svg")
	clear()

// // # 设置参数起点
//   var init_map = HashMap<String, Float64>([("beta_0", 0.0), ("beta_1", 0.0), ("tau", 2.0)])
// // # 超参数
//   var hypers:HashMap<String, Float64> = HashMap<String, Float64>([("mu_0", 0.0), ("tau_0", 1.0), ("mu_1", 0.0), ("tau_1", 1.0), ("alpha", 2.0), ("beta", 1.0)])

//   var beta_0 = init_map["beta_0"]
//   var beta_1 = init_map["beta_1"]
//   var tau = init_map["tau"]

  var beta_0 = 0.0
  var beta_1 = 0.0
  var tau = 2.0

  var mu_0 = 0.0
  var tau_0 = 1.0
  var mu_1 = 0.0
  var tau_1 = 1.0
  var alpha = 2.0
  var beta = 1.0

	let N = 1000
  let m = 100

  var beta_0_trace = Tensor<Float64>(N)
  var beta_1_trace = Tensor<Float64>(N)
  var tau_trace = Tensor<Float64>(N)

  for(i in 0..(N)) {
    beta_0 = sample_beta_0(y, x, beta_1, tau, mu_0, tau_0, r)
    beta_1 = sample_beta_1(y, x, beta_0, tau, mu_1, tau_1, r)
    tau = sample_tau(y, x, beta_0, beta_1, alpha, beta, r)
    beta_0_trace[i] = beta_0
    beta_1_trace[i] = beta_1
    tau_trace[i] = tau
  }

  //初始化抽样横坐标
  var it = Tensor<Float64>(N)
  for(i in 0..N) {
    it[i] = Float64(i + 1)
  }

  plot(it, beta_0_trace).color("red").line_width(2.0)
  hold(true)
  plot(it, beta_1_trace).color("green").line_width(2.0)
	hold(true)
  plot(it, tau_trace).color("blue").line_width(2.0)

	title("Linear regression sampling")
	save("./tests/imgs/mcmc/linearRegression_samplingTrace.svg", "svg")
  

  let beta_0_subTrace = Tensor<Float64>(N - m)
  for(i in 0..(N - m)) {
    beta_0_subTrace[i] = beta_0_trace[m + i]
  }

  let beta_1_subTrace = Tensor<Float64>(N - m)
  for(i in 0..(N - m)) {
    beta_1_subTrace[i] = beta_1_trace[m + i]
  }

  let tau_subTrace = Tensor<Float64>(N - m)
  for(i in 0..(N - m)) {
    tau_subTrace[i] = tau_trace[m + i]
  }

  subplot(1, 3, 0)
  title("beta_0")
  hist(beta_0_subTrace, normalization_alg:Pdf)

  subplot(1, 3, 1)
  title("beta_1")
  hist(beta_1_subTrace, normalization_alg:Pdf)

  subplot(1, 3, 2)
  title("tau")
  hist(tau_subTrace, normalization_alg:Pdf)

  title("Linear regression parameter prediction")
	save("./tests/imgs/mcmc/linearRegression_param.svg", "svg")
	clear()
}

func sample_beta_0(y: Tensor<Float64>, x: Tensor<Float64>, beta_1: Float64, tau: Float64, mu_0: Float64, tau_0: Float64, r: Random): Float64 {
	let N = y.getSize()
  let precision: Float64 = tau_0 + tau * Float64(N)
  var s: Float64 = 0.0
  for(i in 0..N) {
    s += (y[i] - beta_1 * x[i])
  }
  var mean: Float64 = tau_0 * mu_0 + tau * s
  mean /= precision
  return normalSampleFloat64(r, mean, 1.0 / sqrt(precision)) //得到beta_0采样
}


func sample_beta_1(y: Tensor<Float64>, x: Tensor<Float64>, beta_0: Float64, tau: Float64, mu_1: Float64, tau_1: Float64, r: Random): Float64 {
	let N = y.getSize()
  var s1: Float64 = 0.0
  for(i in 0..N) {
    s1 += x[i] * x[i]
  }
  let precision: Float64 = tau_1 + tau * s1

  var s2: Float64 = 0.0
  for(i in 0..N) {
    s2 += ((y[i] - beta_0) * x[i])
  }
  var mean: Float64 = tau_1 * mu_1 + tau * s2
  mean /= precision
  return normalSampleFloat64(r, mean, 1.0 / sqrt(precision)) //得到beta_1采样
}


func sample_tau(y: Tensor<Float64>, x: Tensor<Float64>, beta_0: Float64, beta_1: Float64, alpha: Float64, beta: Float64, r: Random): Float64 {
	let N = y.getSize()
  let alpha_new: Float64 = alpha + Float64(N) / 2.0
  var s: Float64 = 0.0
  for(i in 0..N) {
    s += pow((y[i] - beta_0 - beta_1 * x[i]), 2.0)
  }
  let beta_new: Float64 = beta + s / 2.0
  return Float64(gamSample(Float32(alpha_new), Float32(beta_new))) //得到tau采样
}



