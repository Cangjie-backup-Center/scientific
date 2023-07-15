from std import math.*
from std import time.*

func fannkuchredux(n: Int64): Int64 {
  var perm = Array<Int64>(n, { i => 0 })
  var perml = Array<Int64>(n, { i => 0 })
  var count = Array<Int64>(n, { i => 0 })
  var maxFlipsCount: Int64 = 0
  var permCount: Int64 = 0
  var checksum: Int64 = 0
  
  for (i in 0..n) {
    perml[i] = i
  }
  var r: Int64 = n

  while (true) {
    while (r != 1) {
      count[r - 1] = r
      r = r - 1 
    }

    for (i in 0..n) {
      perm[i] = perml[i]
    }
    var flipsCount: Int64 = 0
    var k: Int64 = perm[0]
    while (k != 0) {
      var k2: Int64 = (k + 1) / Int64(2)
      for (i in 0..k2) {
        var temp: Int64 = perm[i]
        perm[i] = perm[k - i]
        perm[k -i] = temp
      }
      flipsCount = flipsCount + 1
      k = perm[0]
    }

    maxFlipsCount = max(maxFlipsCount, flipsCount)
    if (permCount % 2 ==0) {
      checksum = checksum + flipsCount
    } else {
      checksum = checksum - flipsCount
    }
    while (true) {
      if (r == n) {
        print("checksum = ${checksum}\n")
        return maxFlipsCount
      }

      var perm0: Int64 = perml[0]
      var i: Int64 = 0
      while (i < r) {
        var j: Int64 = i + 1
        perml[i] = perml[j]
        i = j
      } 
      perml[r] = perm0
      count[r] = count[r] - 1
      if (count[r] > 0) {
         break
      }
      r = r + 1
    }
    permCount = permCount + 1
  }
  return maxFlipsCount
}

func main() {
  var start = DateTime.now()
  var n: Int64 = 12
  print("Pfannkuchen(${ n }) = ${ fannkuchredux(n) }\n")
  var end = DateTime.now()
  print("time = ${ end - start }\n")
}