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
import stats.summary.testMean
import stats.summary.testVariance
import stats.summary.testCovariance
import linear.testTensor
import linear.testDchdc
import linear.testDchex
import linear.testDpbsl
import linear.testDpbdi
import linear.testDgesl
import linear.testDpodi
import matplot.testPlot1
import matplot.testPlot2
import matplot.testPlot3
import matplot.testPlot4
import matplot.testPlot5
import matplot.testPlot6
import matplot.testPlot7
import matplot.testPlot8
import matplot.testPlot9
import matplot.testPlot10
import matplot.testPlot11
import matplot.testPlot12
import matplot.testHist1
import matplot.testHist2
import matplot.testHist3
import matplot.testTruncNormal
import matplot.testDistrib1
import matplot.testDistrib2


func main() {
  testNormal()
  testBinom()
  testBeta()
  testChisq()
  testGamma()
  testCauchy()
  testErlang()
  testNumbers()
  testMean()
  testVariance()
  testCovariance()
  testExponential()
  testLaplace()
  testLognorm()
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

  testPlot1()
  testPlot2()
  testPlot3()
  testPlot4()
  testPlot5()
  testPlot6()
  testPlot7()
  testPlot8()
  testPlot9()
  testPlot10()
  testPlot11()
  testPlot12()
  testHist1()
  testHist2()
  testHist3()
  testTruncNormal()

  testDistrib1()
  testDistrib2()

  return
}