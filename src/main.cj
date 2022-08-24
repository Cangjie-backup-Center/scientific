from std import io.*
from std import os.*
from std import argopt.*
from std import convert.*
from encoding import json.*

import special.testSpecial
import stats.normal.testNormal
import stats.normal.testTruncNormal
import stats.discrete.testBernoulli
import stats.discrete.testBetabinom
import stats.discrete.testBoltzmann
import stats.discrete.testDlaplace
import stats.discrete.testBinom
import stats.discrete.testGeom
import stats.discrete.testHypergeom
import stats.discrete.testPoisson
import stats.continuous.testChisq
import stats.continuous.testGamma
import stats.continuous.testCauchy
import stats.continuous.testErlang
import stats.continuous.testExponential
import stats.continuous.testLaplace
import stats.continuous.testRayleigh
import stats.continuous.testLognorm
import stats.continuous.testT
import stats.continuous.testF
import stats.continuous.testBetaprime
import stats.continuous.testBradford
import stats.continuous.testBurr
import stats.continuous.testBurr12
import stats.continuous.testChi
import stats.continuous.testCosine
import stats.continuous.testCrystalball
import stats.continuous.testDgamma
import stats.continuous.testDweibull
import stats.continuous.testExpon
import stats.continuous.testExponnorm
import stats.continuous.testExponweib
import stats.continuous.testExponpow
import stats.continuous.testFatiguelife
import stats.continuous.testFisk
import stats.continuous.testFoldcauchy
import stats.continuous.testFoldnorm
import stats.continuous.testGenlogistic
import stats.continuous.testGennorm
import stats.continuous.testGenexpon
import stats.continuous.testGenextreme
import stats.continuous.testGumbel_l
import stats.continuous.testGumbel_r
import stats.continuous.testGausshyper
import stats.continuous.testGengamma
import stats.continuous.testGenhalflogistic
import stats.continuous.testGilbrat
import stats.continuous.testGompertz
import stats.continuous.testHalfcauchy
import stats.continuous.testHalflogistic
import stats.continuous.testHalfnorm
import stats.continuous.testHalfgennorm
import stats.continuous.testHypsecant
import stats.continuous.testInvgamma
import stats.continuous.testInvgauss
import stats.continuous.testJohnsonsb
import stats.continuous.testJohnsonsu
import stats.continuous.testKappa4
import stats.continuous.testKappa3
import stats.continuous.testKlaplace_asymmetric
import stats.continuous.testLevy
import stats.continuous.testLevy_l
import stats.continuous.testLogistic
import stats.continuous.testLoggamma
import stats.continuous.testLoglaplace
import stats.continuous.testLoguniform
import stats.continuous.testLomax
import stats.continuous.testMaxwell
import stats.continuous.testMielke
import stats.continuous.testMoyall
import stats.continuous.testNakagami
import stats.continuous.testNorminvgauss
import stats.continuous.testPareto_
import stats.continuous.testPearson3
import stats.continuous.testPowerlaw
import stats.continuous.testPowerlognorm
import stats.continuous.testPowernorm
import stats.continuous.testRdist
import stats.continuous.testRayleigh
import stats.continuous.testRecipinvgauss
import stats.continuous.testSemicircular
import stats.continuous.testSkewcauchy
import stats.continuous.testTrapezoid 
import stats.continuous.testTriang
import stats.continuous.testTruncweibull_min
import stats.continuous.testWeibull_min
import stats.continuous.testWeibull_max
import stats.continuous.testInvweibull
import stats.continuous.testVonmises
import stats.continuous.testVonmises_line
import stats.continuous.testWald
import stats.continuous.testWrapcauchy
import stats.continuous.lognormSample
import stats.continuous.testUniform
import stats.multivariate.testMultiNormal
import stats.multivariate.testMatrixNormal
import stats.multivariate.testWishart
import stats.multivariate.testDirichlet
import stats.multivariate.testInvwishart
import stats.summary.testSkew
import stats.summary.testKurtosis
import stats.correlation.testPearsonR
import stats.stattest.testChisquare
import stats.stattest.testRanktest
import stats.stattest.testTTest
import stats.random.*
import stats.continuous.betaCDF
import numbers.testNumbers
import numbers.testComplex
import stats.summary.testSummaryBasic
import stats.summary.testSummaryOrder
import linear.*
import linear.benchmarks.*
import fft.testFFT
import matplot.testPlot
import matplot.testHist
import matplot.testDistrib
import matplot.testPlot3d
import matplot.testErrorBar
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
import matplot.testPie
import matplot.testHeatMap
import matplot.testParallelPlot
import matplot.testBarPlot
import matplot.testWordCloud
import matplot.testPareto
import matplot.testStemPlot
import matplot.testStemPlot3d
import matplot.testSurface
import matplot.testSurfaceContour
import matplot.testMesh
import matplot.testMeshContour
import matplot.testMeshCurtain
import matplot.testFunctionSurface
import matplot.testFunctionMesh
import matplot.testWaterfall
import matplot.testFence
import matplot.testRibbon
import matplot.testContour
import matplot.testFilledContour
import matplot.testFunctionContour
import matplot.testImageShow
import matplot.continuousPlot
import matplot.testPolarPlot
import matplot.testPolarScatter
import matplot.testPolarHist
import matplot.testQuiver
import matplot.testImageMatrix
import matplot.testGraph

import matplot.testTCDF
import ode.testOde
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

func runUnitTests() {
    print("* Test foundations\n")
    testNumbers()
    testComplex()

    print("* Test special functions\n")
    testSpecial()

    print("* Test distributions\n")
    testRandom()

    print("  + Test continuous distributions\n")
    continuousPlot()
    testNormal()
    testTruncNormal()
    testChisq()
    testGamma()
    testCauchy()
    testErlang()
    testExponential()
    testLaplace()
    testLognorm()
    testRayleigh()
    testT()
    testF()
    testBetaprime()
    testBradford()
    testBurr()
    testBurr12()
    testChi()
    testCosine()
    testCrystalball()
    testDgamma()
    testDweibull()
    testExpon()
    testExponnorm()
    testExponweib()
    testExponpow()
    testFatiguelife()
    testFisk()
    testFoldcauchy()
    testFoldnorm()
    testGenlogistic()
    testGennorm()
    testGenexpon()
    testGenextreme()
    testGumbel_l()
    testGumbel_r()
    testGausshyper()
    testGengamma()
    testGenhalflogistic()
    testGilbrat()
    testGompertz()
    testHalfcauchy()
    testHalflogistic()
    testHalfnorm()
    testHalfgennorm()
    testHypsecant()
    testInvgamma()
    testInvgauss()
    testInvweibull()
    testJohnsonsb()
    testJohnsonsu()
    testKappa4()
    testKappa3()
    testKlaplace_asymmetric()
    testLevy()
    testLevy_l()
    testLogistic()
    testLoggamma()
    testLoglaplace()
    testLoguniform()
    testLomax()
    testMaxwell()
    testMielke()
    testMoyall()
    testNakagami()
    testNorminvgauss()
    testPareto_()
    testPearson3()
    testPowerlaw() 
    testPowerlognorm()
    testPowernorm()
    testRdist()
    testRayleigh()
    testRecipinvgauss()
    testSemicircular()
    testSkewcauchy()
    testTrapezoid() 
    testTriang()
    testTruncweibull_min()
    testWeibull_min()
    testWeibull_max() 
    testVonmises()
    testVonmises_line()
    testWald()
    testWrapcauchy()
    testUniform()

    print("  + Test discrete distributions\n")
    testBernoulli()
    testBetabinom()
    testBinom()
    testBoltzmann()
    testDlaplace()
    testGeom()
    testHypergeom()
    testPoisson()
    
/*
    print("* Test summary statistics\n")
    testSummaryBasic()
    testSummaryOrder()
    testSkew()
    testKurtosis()

    print("* Test multinorm distributions\n")
    testMultiNormal()
    testWishart()
    testMatrixNormal()
    testDirichlet()
    testInvwishart()

    print("* Test correlation functions\n")
    testPearsonR() 

    print("* Test statistical tests\n")
    testChisquare()
    testRanktest()
    testTTest()

    print("* Test linear algebra\n")
    print("  + Test LAPACK functions\n")
    testCBlasLevel1()
    testCBlasLevel2()
    testCBlasLevel3()
    testDchdc()
    testDchex()
    testDpbsl()
    testDpbdi()
    testDgesl()
    testDpodi()
    testDgeqrf()
    testDormqr()
    testQr()
    testDgesvd()
    testSvd()
    testSvd2()
    testSvdvals()
    testDiagsvd()
    testOrth()
    testNullspace()
    testPolar()
    testDgetrf()
    testLu()
    testDgetri()
    testInv()
    testLapackSolve()
    testLapackNorm()
    testPinv()
    testDgeev()
    testEig()
    testProcrustes()
    testBandwidth()
    testSymmetric()
    testHermitian()
    testLuFactor()
    testDgetrs()
    testLuSolve()
    testSubspaceAngles()
    testLstsq()
    testDpotrf()
    testDpotrs()
    testCholesky()
    testChoFactor()
    testChoSolve()
    testDgees()
    testSchur()
    testMatrixFunctions()
    print("* Test FFT\n")
    testFFT()

    print("* Test plotting functions\n")
    // testPlot()
    // testHist()
    // testDistrib()
    // testPlot3d()
    // testErrorBar()
    // testScatterPlot()
    // testArea()
    // testStairs()
    // testPie()
    // testLogLogPlot()
    // testSemiLogPlot()
    // testBoxChart()
    // testScatter3Plot()
    // testFuntionPlot()
    // testFImplicitPlot()
    // testFunctionPlot3d()
    // testBinnedScatter()
    // testPlotMatrix()
    // testHeatMap()
    // testParallelPlot()
    // testWordCloud()
    // testPareto()
    // testStemPlot()
    // testStemPlot3d()
    // testSurface()
    // testSurfaceContour()
    // testMesh()
    // testMeshContour()
    // testMeshCurtain()
    // testFunctionSurface()
    // testFunctionMesh()
    // testWaterfall()
    // testFence()
    // testRibbon()
    // testContour()
    // testFilledContour()
    // testFunctionContour()
    // testImageShow()
    // testTCDF()
    // testBarPlot()
    // testPolarPlot()
    // testPolarScatter()
    // testPolarHist()
    // testQuiver()
    // testImageMatrix()
    testGraph()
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
    print("* Test ODE\n")
    testOde()
*/
    return
}

main() {
    // Check for system arguments
    let args = os.getArgs()
    let argOpt = ArgOpt(args, "", Array<String>(["size=", "seed=", "test="]))
    let test: Option<String> = argOpt.getArg("--test")
    match (test) {
        case Some(v) =>
            let size = parseInt64(argOpt.getArg("--size").getOrThrow()).getOrThrow()
            let seed = parseInt64(argOpt.getArg("--seed").getOrThrow()).getOrThrow()
            var time: Float64 = 0.0
            if (test == "mult") {
                time = multPerformance(size, seed)
            } else if (test == "solve") {
                time = solvePerformance(size, seed)
            } else if (test == "inv") {
                time = invPerformance(size, seed)
            } else {
                throw IllegalArgumentException("Unrecognized testname.")
            }
            println(time)
            return
        case None => ()
    }

    // Otherwise, run unit tests
    runUnitTests()
}