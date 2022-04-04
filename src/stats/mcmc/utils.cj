package stats.mcmc

import linear.*
import matplot.*

public func plotTrace(draws: Tensor<Float64>, path: String) {
    let trace: Tensor<Float64> = draws.transpose()
    let n = trace.getRows()
    for(i in 0..n) {

        let res = trace.subtensor(i)
        subplot(1, 2, 0)
        hist(res)
        // title("${path}")

        subplot(1, 2, 1)
        plot(res)
        // title("${path}")
        save("./tests/imgs/mcmc/rwmc/${path}/figure_${i}.svg", "svg")
        clear()
    }
}