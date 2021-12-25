// import Random.*
import stats.normal.testNormal
import stats.discrete.testBernoulli
import stats.discrete.testGeom
import stats.discrete.testPoisson
import stats.continuous.testBeta
import stats.continuous.testChi
import stats.continuous.testGamma
import stats.continuous.testCauchy
import stats.continuous.testErlang
import stats.continuous.testExponential
import stats.continuous.testLaplace
import stats.continuous.testRayleigh
import stats.continuous.testLognorm
import stats.summary.testSkew
import stats.summary.testKurtosis
import stats.random.*
import stats.continuous.betaCDF
import numbers.testNumbers
import functions.testMean
import linear.testTensor
import linear.testDchdc
import linear.testDchex
import linear.testDpbsl
import linear.testDpbdi
import linear.testDgesl
import linear.testDpodi
import matplot.testPlot



func main() {
  testNormal()
  testBernoulli()
  testBeta()
  testChi()
  testGamma()
  testCauchy()
  testErlang()
  testNumbers()
  testMean()
  testExponential()
  testLaplace()
  testRayleigh()
  testGeom()
  testPoisson()
  testRandom()
  testSkew()
  testKurtosis()
  testDchdc()
  testDchex()
  testDpbsl()
  testDpbdi()
  testTensor()
  testDgesl()
  testDpodi()
  testPlot()
}