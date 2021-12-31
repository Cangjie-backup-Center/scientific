// import Random.*
import stats.normal.testNormal
import stats.discrete.testBinom
import stats.discrete.testGeom
import stats.discrete.testPoisson
import stats.continuous.testBeta
import stats.continuous.testChisq
import stats.continuous.testGamma
import stats.continuous.testCauchy
import stats.continuous.testErlang
import stats.continuous.testExponential
import stats.continuous.testLaplace
import stats.continuous.testRayleigh
import stats.continuous.testLognorm
import stats.continuous.lognormSample
import stats.summary.testSkew
import stats.summary.testKurtosis
import stats.random.*
import stats.continuous.betaCDF
import numbers.testNumbers
import stats.summary.testSummaryBasic
import stats.summary.testSummaryOrder
import linear.testTensor
import linear.testDchdc
import linear.testDchex
import linear.testDpbsl
import linear.testDpbdi
import linear.testDgesl
import linear.testDpodi
import matplot.testPlot
import matplot.testHist
import matplot.testDistrib


func main() {
  testNormal()
  testBinom()
  testBeta()
  testChisq()
  testGamma()
  testCauchy()
  testErlang()
  testNumbers()

  print("* Test summary statistics\n")
  testSummaryBasic()
  testSummaryOrder()
  testSkew()
  testKurtosis()
  testExponential()
  testLaplace()
  testLognorm()
  testRayleigh()
  testGeom()
  testPoisson()
  testRandom()
  testDchdc()
  testDchex()
  testDpbsl()
  testDpbdi()
  testTensor()
  testDgesl()
  testDpodi()

  print("* Test plotting functions\n")
  testPlot()
  testHist()
  testDistrib()

  return
}