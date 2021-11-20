package stats.Utils

//求阶乘
external func fac(n: Int64) {
  var ans = 1;
  for (i in 1..(n + 1)) {
    ans *= i
  }
  return ans
}

//求抽样数
external func C(n: Int64, m: Int64) {
  return fac(n) * fac(n - m) / fac(m)
}
