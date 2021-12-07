// import Random.*
import stats.normal.testNormal
import stats.normal.testUniform
import stats.discrete.testBernoulli
import stats.continuous.testBeta
import stats.continuous.testCauchy
import numbers.testNumbers
import functions.testMean
import linear.testTensor

func main() {
  testNormal()
  testUniform()
  testBernoulli()
  testBeta()
  testCauchy()
  testNumbers()
  testMean()
  testTensor()
}