package utils

from std import math.*

external class AssertionException <: Exception {
  
}

external func assertEqual<T>(a:T, b:T): Unit where T <: Equatable<T> {
  if (a == b) {
    return ()
  } else {
    throw AssertionException()
  }
}

external func assertApproxEqual(a: Float64, b: Float64): Unit {
  if (abs(a - b) < 1e-7) {
    return ()
  } else {
    throw AssertionException()
  }
}

external func assertApproxEqual(a: Float64, b: Float64, atol: Float64): Unit {
  if (abs(a - b) < atol) {
    return ()
  } else {
    throw AssertionException()
  }
}

external func assertTrue(b:Bool): Unit {
  if (b) {
    return ()
  } else {
    throw AssertionException()
  }
}
