import stats.normal.testNormal
import stats.discrete.testBinom
import stats.discrete.testGeom
import stats.discrete.testPoisson
import stats.continuous.testChisq
import stats.continuous.testGamma
import stats.continuous.testCauchy
import stats.continuous.testErlang
import stats.continuous.testExponential
import stats.continuous.testLaplace
import stats.continuous.testRayleigh
import stats.continuous.testLognorm
import stats.continuous.lognormSample
import stats.multivariate.testMultiNorm
import stats.multivariate.testMatrixNorm
import stats.multivariate.testWishart
import stats.multivariate.testDirichlet
import stats.multivariate.testInvwishart
import stats.summary.testSkew
import stats.summary.testKurtosis
import stats.random.*
import stats.continuous.betaCDF
import numbers.testNumbers
import stats.summary.testSummaryBasic
import stats.summary.testSummaryOrder
import linear.testTensor
import linear.testTensorLarge
import linear.testDchdc
import linear.testDchex
import linear.testDpbsl
import linear.testDpbdi
import linear.testDgesl
import linear.testDgeslLarge
import linear.testDpodi
import linear.testDgemm
import linear.testOriginalDgemm
import linear.testDgeqrf
import linear.testDormqr
import linear.testQr
import linear.testDgesvd
import linear.testSvd
import linear.testDgetrf
import linear.testLu
import linear.testDgetri
import linear.testInv
import linear.dgeslPerformance
import linear.dchdcPerformance
import linear.dgesvPerformance
import linear.dgemmPerformance
import linear.invPerformance
import linear.testDgesv
// import linear.testOpenblasDgesv
import matplot.testPlot
import matplot.testHist
import matplot.testDistrib
import matplot.testPlot3d
import matplot.testScatterPlot
import matplot.testArea
import matplot.testStairs
import matplot.testLogLogPlot
import matplot.testSemiLogPlot
import matplot.testBoxChart
import matplot.testScatter3Plot
import matplot.testFuntionPlot
import matplot.testFImplicitPlot
import matplot.testFunctionPlot3d
import matplot.testBinnedScatter
import matplot.testPlotMatrix
/*
import stats.mcmc.hmc.testHmcNorm
import stats.mcmc.hmc.testHmcLinear

import stats.mcmc.hmc.testHmcLogistics
import stats.mcmc.rwmc.testRwmcNorm
import stats.mcmc.rwmc.testRwmcLinear
import stats.mcmc.rwmc.testRwmcPoisson

import stats.mcmc.mala.testMalaNorm
import stats.mcmc.mala.testMalaLinear
*/

main() {

  print("* Test foundations\n")
  testNumbers()
  testTensor()

  print("* Test distributions\n")
  testRandom()

  print("  + Test continuous distributions\n")
  testNormal()
  testChisq()
  testGamma()
  testCauchy()
  testErlang()
  testExponential()
  testLaplace()
  testLognorm()
  testRayleigh()

  print("  + Test discrete distributions\n")
  testBinom()
  testGeom()
  testPoisson()

  print("* Test summary statistics\n")
  testSummaryBasic()
  testSummaryOrder()
  testSkew()
  testKurtosis()

  print("* Test multinorm distributions\n")
  testMultiNorm()
  testWishart()
  testMatrixNorm()
  testDirichlet()
  testInvwishart() 

  print("* Test linear algebra\n")
  print("  + Test LAPACK functions\n")
  testDchdc()
  testDchex()
  testDpbsl()
  testDpbdi()
  testDgesl()
  testDpodi()
  testDgemm()
  testDgesv()
  testDgeqrf()
  testDormqr()
  testQr()
  testDgesvd()
  testSvd()
  testDgetrf()
  testLu()
  testDgetri()
  testInv()
  dgesvPerformance()
  invPerformance()

  print("* Test plotting functions\n")
  // testPlot()
  // testHist()
  // testDistrib()
  // testPlot3d()
  // testScatterPlot()
  // testArea()
  // testStairs()
  // testLogLogPlot()
  // testSemiLogPlot()
  // testBoxChart()
  // testScatter3Plot()
  // testFuntionPlot()
  // testFImplicitPlot()
  // testFunctionPlot3d()
  // // testBinnedScatter()
  // testPlotMatrix()
  print("* Test plotting functions over\n")
  /*
  print("* Test mcmc\n")
  print("  + Test HMC\n")

  testHmcNorm()
  testHmcLinear()

  testHmcLogistics()
  print("  + Test RWMC\n")
  testRwmcNorm()
  testRwmcLinear()
  testRwmcPoisson()
  print("  + Test MALA\n")
  testMalaNorm()
  testMalaLinear()
  */
  return
}