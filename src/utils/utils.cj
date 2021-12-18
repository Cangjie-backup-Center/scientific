package utils

from std import math.*

import numbers.Float

external class AssertionException <: Exception {
  var message: String

  init() {
    this.message = ""
  }

  init(message: String) {
    this.message = message
  }
}

external func assertEqual<T>(a:T, b:T): Unit where T <: Equatable<T> {
  if (a == b) {
    return ()
  } else {
    throw AssertionException()
  }
}

external func assertApproxEqual<T>(a:T, b:T): Unit where T <: Float<T> {
  if (T.abs(a - b) < T.fromFloat(1e-7)) {
    return ()
  } else {
    throw AssertionException()
  }
}

external func assertApproxEqual<T>(a:T, b:T, atol:T): Unit where T <: Float<T> {
  if (T.abs(a - b) < atol) {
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
