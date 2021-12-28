package stats.continuous

import stats.utils.*
from std import math.*

/*
 * Probability density function for erlang distribution
 */
external func erlangPDF(x: Float64, m: Int64, beta: Float64): Float64 {
  if (x < 0.0) {
		return 0.0
	} else {
	  return pow(beta, Float64(-m)) * pow(x, Float64(m - 1)) / Float64(fac(m - 1)) * pow(E64, - x / beta)
	}
}

external func erlangSample(r: Random, m: Int64, beta: Float64): Float64{
    var u:Float64 = 1.0
    var x:Float64 = 0.0
    for(i in 0..UInt32(m)) {
			u *= uniformSample(r)
		}
		x = -beta * log(u)
		return x
}

external func testErlang() {

  //erlang分布的密度函数测试
  print("erlangPDF test:\n")
  // print("erlangPDF(1, 2.0, 0.0) = ${erlangPDF(1, 2.0, 0.0)}\n")
  // print("erlangPDF(1, 2.0, 1.0) = ${erlangPDF(1, 2.0, 1.0)}\n")
  // print("erlangPDF(1, 2.0, 2.0) = ${erlangPDF(1, 2.0, 2.0)}\n")
  // print("erlangPDF(1, 2.0, 3.0) = ${erlangPDF(1, 2.0, 3.0)}\n")
  // print("erlangPDF(1, 2.0, 4.0) = ${erlangPDF(1, 2.0, 4.0)}\n")

}

// external func testErlangSample() {
//   //erlang分布取样测试
//   print("erlang sample test:\n")
//   for(i in 0..10) {
//     print("Erlang distribution sample: erlangSample(1, 2.0) = ${erlangSample(1, 2.0)}")
//   }
// }
