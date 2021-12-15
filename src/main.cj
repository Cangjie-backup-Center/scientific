// import Random.*
import stats.normal.testNormal
import stats.normal.testUniform
import stats.discrete.testBernoulli
import stats.discrete.testGeom
import stats.discrete.testPoisson
import stats.continuous.testBeta
import stats.continuous.testCauchy
import stats.continuous.testErlang
import stats.continuous.testExponential
import stats.continuous.testLaplace
import stats.continuous.testRayleigh
import numbers.testNumbers
import functions.testMean
import linear.testTensor
import linear.testDchdc
import linear.testDchex

import stats.random.*

func main() {
  testNormal()
  testUniform()
  testBernoulli()
  testBeta()
  testCauchy()
  testErlang()
  testNumbers()
  testMean()
  testTensor()
  testExponential()
  testLaplace()
  testRayleigh()
  testGeom()
  testPoisson()
  testDchdc()
  testDchex()
}