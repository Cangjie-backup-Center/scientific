package stats.continuous

import stats.utils.*

/*
 * Probability density function for cauchy distribution
 */
func cauchyPDF(alpha: Float64, beta: Float64, x: Float64): Float64 {
  return beta / (PI64 * (pow(beta, Float64(2)) + pow(x - alpha, Float64(2))))
}

func cauchyCDF(alpha: Float64, beta: Float64, x: Float64): Float64 {
  return 0.5 + 1.0 / PI64 * atan(x - alpha / beta)
}


external func cauchySample(alpha: Float64, beta: Float64): Float64{
  var u: Float64 = uniformSample()	//均匀分布
	var x = (alpha - beta) / tan(PI64 * u)
  return x
}

external func testCauchy() {

  //标准柯西分布的密度函数测试
  print("cauchyPDF test:\n")
  print("cachy(-2) pdf in pyhton: 0.06366197723675814; in cangjie: ${cauchyPDF(0.0, 1.0, -2.0)}\n")
  print("cachy(-1) pdf in python: 0.15915494309189535, in cangjie: ${cauchyPDF(0.0, 1.0, -1.0)}\n")
  print("cachy(0)  pdf in python: 0.3183098861837907,  in cangjie: ${cauchyPDF(0.0, 1.0, 0.0)}\n")
  print("cachy(1)  pdf in python: 0.15915494309189535, in cangjie: ${cauchyPDF(0.0, 1.0, 1.0)}\n")
  print("cachy(2)  pdf in pyhton: 0.06366197723675814; in cangjie: ${cauchyPDF(0.0, 1.0, 2.0)}\n")

  //标准柯西分布的累积密度函数测试
  print("cauchyCDF test:\n")
  print("cachy(-2) cdf in pyhton: 0.14758361765043326; in cangjie: ${cauchyCDF(0.0, 1.0, -2.0)}\n")
  print("cachy(-1) cdf in pyhton: 0.25;                in cangjie: ${cauchyCDF(0.0, 1.0, -1.0)}\n")
  print("cachy(0)  cdf in pyhton: 0.5;                 in cangjie: ${cauchyCDF(0.0, 1.0, 0.0)}\n")
  print("cachy(1)  cdf in pyhton: 0.75;                in cangjie: ${cauchyCDF(0.0, 1.0, 1.0)}\n")
  print("cachy(2)  cdf in pyhton: 0.8524163823495667;  in cangjie: ${cauchyCDF(0.0, 1.0, 2.0)}\n")

  //标准柯西分布取样测试
  print("cauchy sample test:\n")
  for(i in 0..10) {
    print("Standard Cauchy distribution sample: cauchySample(0.0, 1.0) = ${cauchySample(0.0, 1.0)}\n")
  }

}