package stats.utils

//Calculating factorial
external func fac(n: Int64) {
  var ans = 1;
  for (i in 1..(n + 1)) {
    ans *= i
  }
  return ans
}

//Calculating combination number
external func comb(n: Int64, m: Int64) {
  return fac(n) / fac(n - m) / fac(m)
}
