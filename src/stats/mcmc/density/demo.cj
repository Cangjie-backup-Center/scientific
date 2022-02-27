package stats.mcmc.density

from std import math.*
import stats.normal.normalSampleFloat64
import stats.random.Random
import stats.continuous.uniformSample
import linear.linspace
import linear.Tensor
import matplot.*
import stats.continuous.laplacePDF

func pi(x:Float64): Float64 {
	return laplacePDF(x, 2.0, 1.0)
}

external func testDensity() {

	let m = 10000
	let N = 100000
	let r = Random()
	r.setSeed(10)

	var sample = Tensor<Float64>(m + N)

	for(i in 0..(m + N - 1)) {

		var x = sample[i]
		var x_hat = normalSampleFloat64(r, x, 1.0)
		let alpha = min(1.0, (pi(x_hat) / pi(x)))

		let u = uniformSample(r)

		if(u < alpha) {
			sample[i + 1] = x_hat
		} else {
			sample[i + 1] = x
		}

	}

	let x = linspace(Float64(-20.0), Float64(20.0), num:1001)
	let y = x.apply({ x => pi ( x )})

	plot(x, y).color("red").line_width(2.0)
	hold(true)
	let z = Tensor<Float64>(N)
	for(i in 0..N) {
		z[i] = sample[i + m]
	}
	hist(z, normalization_alg:Pdf)

	save("./tests/imgs/mcmc/Density.svg", "svg")
	clear()
}
