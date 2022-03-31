package stats.mcmc
from std import math.*

@differentiable
func f(x: Float64, y: Float64) : Float64 {
    return x * x * y
}

@adjoint [primal: f]
func g(x: Float64, y: Float64): (Float64)*((Float64) -> Float64 * Float64) {
    let x_squre = x * x
    return (
        x_squre * x,
        { dy: Float64 =>
            return (dy * x_squre * 2.0, dy * 2.0)
        }
    )
}


// @differentiable [except: [x]]
// external func normalPDF(x: Float64, mean: Float64, std: Float64): Float64 {
//   let temp = 1.0 / sqrt(2.0 * PI64) * exp(-pow(x - mean, 2.0) / (2.0 * pow(std, 2.0)))
//   return temp
// }

// @adjoint [primal: normalPDF]
// external func normalPDFAcc(x: Float64, mean: Float64, std: Float64): (Float64)*((Float64) -> Float64 * Float64) {
//   let temp = 1.0 / sqrt(2.0 * PI64) * exp(-pow(x - mean, 2.0) / (2.0 * pow(std, 2.0)))
//   return (
//   temp,
//   { dy: Float64 =>
//     return (temp * (-(mean - x) / pow(std, 2.0)),  temp * (- 1.0 / std + pow(x - mean, 2.0) / pow(std, 3.0)))
//     }
//   )
// }



// func main() {
external func testMCMC() {

    // let product_grad = grad(normalPDF, (0.0, 3.0, 2.0))
    // print(product_grad[0].toString() + "\n") 
    // print(product_grad[1].toString() + "\n")

    let product_grad = grad(f, (2.0, 3.0))
    print(product_grad[0].toString()) 
    print(product_grad[1].toString()) 
}

