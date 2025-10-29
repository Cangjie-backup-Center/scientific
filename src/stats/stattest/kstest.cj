package scientific.stats.stattest

import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

import scientific.linear.*
import scientific.numbers.*
import scientific.stats.normal.*

// foreign func smirnov(a: Int64, b: Float64): Float64

// func removedup(data: Vector<Float64>): Vector<Float64> {
//     let n = data.size()
//     if (n == 0 || n == 1) {
//         return data.copy()
//     }

//     var dup_num = 0
//     for (i in 1..n) {
//         if (data[i] == data[i - 1]) {
//             dup_num += 1
//         }
//     }

//     let n_res = n - dup_num
//     let res = vector<Float64>(n_res, 0.0)

//     var index = 1
//     for (i in 1..n) {
//         if (data[i] != data[i - 1]) {
//             res[index] = data[i]
//             index += 1
//         }
//     }
//     res[0] = data[0]
//     return res
// }


// func compute_dplus(cdfdata: Vector<Float64>): Float64 {
//     let n = cdfdata.size()
//     let temp = linspace(1.0, Float64(n), num: n) / Float64(n) - cdfdata
//     let res = max(temp)
//     return res
// }

// func compute_dminus(cdfdata: Vector<Float64>): Float64 {
//     let n = cdfdata.size()
//     let temp = cdfdata - linspace(0.0, Float64(n - 1), num: n) / Float64(n)
//     let res = max(temp)
//     return res
// }


// public func ks_1samp(data_in: Vector<Float64>, cdf: (Float64) -> Float64, alternative!:String = "two-sided"): (Float64, Float64) {
//     let n = data_in.size()
//     let data = sorted(data_in) // increasing order
//     let cdfvals = data.apply({x => cdf(x)})
//     var t = Float64.NaN
//     var p = Float64.NaN

//     if (alternative == "less") {
//         t = compute_dminus(cdfvals)
//         p = unsafe{ smirnov(n, t) }
//     } else if (alternative == "greater") {
//         t = compute_dplus(cdfvals)
//         p = unsafe{ smirnov(n, t) }
//     } else {
//         /* two-sided */
//         let t1 = compute_dminus(cdfvals)
//         let t2 = compute_dplus(cdfvals)
//         t = max(t1, t2)

//         /* mode == 'approx' */
//         p = 2.0 * unsafe { smirnov(n, t) }
//     }

//     return (t, p)
// }


// public func ks_2samp(a: Vector<Float64>, b: Vector<Float64>, alternative!:String = "two-sided"): (Float64, Float64) {
//     /* compute ks statistic value */
//     let c = concat(a, b)

//     let n1 = a.size()
//     let n2 = b.size()

//     let a_sort = sorted(a)
//     let b_sort = sorted(b)
//     var c_sort = sorted(c)
//     c_sort = removedup(c_sort)
//     let n = c_sort.size()

//     var k1 = 0
//     var k2 = 0
//     var res_t = Float64.NaN
//     var res_p = Float64.NaN
//     let a_cdf = vector<Float64>(n, 0.0)
//     let b_cdf = vector<Float64>(n, 0.0)

//     for (i in 0..n) {
//         if (k1 < n1 && c_sort[i] == a_sort[k1]) {
//             a_cdf[i] = (Float64(k1) + 1.0) / Float64(n1) 
//             b_cdf[i] = (Float64(k2)) / Float64(n2) 
//             k1 += 1
//         }
//         if (k2 < n2 && c_sort[i] == b_sort[Int64(k2)]) {
//             a_cdf[i] = (Float64(k1)) / Float64(n1) 
//             b_cdf[i] = (Float64(k2) + 1.0) / Float64(n2) 
//             k2 += 1
//         }
//     }

//     let cddiffs = a_cdf - b_cdf

//     var min_s = Float64.NaN
//     let min_t = -min(cddiffs)
//     if (min_t <= 0.0) {
//         min_s = 0.0
//     } else if (min_t >= 1.0) {
//         min_s = 1.0
//     } else {
//         min_s = min_t
//     }

//     let max_s = max(cddiffs)

//     if (alternative == "less") {
//         res_t = min_s
//     } else if (alternative == "greater") {
//         res_t = max_s
//     } else {
//         res_t = max(min_s, max_s)
//     }

//     /* compute p value, mode == 'asymp' */
//     var m1 = 0.0
//     var m2 = 0.0
//     if (n1 > n2) {
//         m1 = Float64(n1)
//         m2 = Float64(n2)
//     } else {
//         m1 = Float64(n2)
//         m2 = Float64(n1)
//     }

//     let m_t = (m1 * m2) / (m1 + m2)
//     if (alternative == "two-sided") {
//         res_p = 2.0 * unsafe { smirnov(Int64(round(m_t)), res_t) }
//     } else {
//         let z = sqrt(m_t) * res_t
//         let exp_t = - 2.0 * z * z - 2.0 * z * (m1 + 2.0 * m2) / sqrt(m1 * m2 * (m1 + m2)) / 3.0
//         res_p = exp(exp_t)
//     }

//     return (res_t, res_p)
// }


// public func kstest(a: Vector<Float64>, b: Vector<Float64>, alternative!:String = "two-sided"): (Float64, Float64) {
//     return ks_2samp(a, b, alternative: alternative)
// }

// public func kstest(a: Vector<Float64>, cdf: (Float64) -> Float64, alternative!:String = "two-sided"): (Float64, Float64) {
//     return ks_1samp(a, cdf, alternative: alternative)
// }


// @Test
// public class TestKSTest {
//     @TestCase
//     func testKS1Samp(): Unit {
//         let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
//         let (t1, prob1) = ks_1samp(a1, normalCDF)
//         @Assert(approxEqual(t1,    0.8413447460685429,     atol:1e-6))
//         @Assert(approxEqual(prob1, 3.189750738921233e-05,  atol:1e-6))
//         let (t2, prob2) = ks_1samp(a1, normalCDF, alternative: "less")
//         @Assert(approxEqual(t2,    0.8413447460685429,     atol:1e-6))
//         @Assert(approxEqual(prob2, 1.5948753694606163e-05, atol:1e-6))
//         let (t3, prob3) = ks_1samp(a1, normalCDF, alternative: "greater")
//         @Assert(approxEqual(t3,    9.865877004244794e-10,  atol:1e-6))
//         @Assert(approxEqual(prob3, 0.9999999990134123,     atol:1e-6))
//     }

//     @TestCase
//     func testKS2Samp(): Unit {
//         let a1 = vector([1.0, 2.0, 3.0, 4.0, 5.0, 6.0])
//         let a2 = vector([6.0, 11.0, 5.0, 7.0, 8.0, 20.0])
//         let (t1, prob1) = ks_2samp(a1, a2)
//         @Assert(approxEqual(t1,    0.6666666666666666,     atol:1e-6))
//         @Assert(approxEqual(prob1, 0.07407407407407403,    atol:1e-6))
//         let (t2, prob2) = ks_2samp(a1, a2, alternative: "less")
//         @Assert(approxEqual(t2,    0.0,                    atol:1e-6))
//         @Assert(approxEqual(prob2, 1.0,                    atol:1e-6))
//         let (t3, prob3) = ks_2samp(a1, a2, alternative: "greater")
//         @Assert(approxEqual(t3,    0.6666666666666666,     atol:1e-6))
//         @Assert(approxEqual(prob3, 0.03567399334725236,    atol:1e-6))
//     }
// }
