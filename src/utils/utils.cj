package utils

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

external func assertTrue(b:Bool): Unit {
  if (b) {
    return ()
  } else {
    throw AssertionException()
  }
}
