Unit testing
============

We use a basic unit testing framework for testing the various parts of the package.


``AssertionException`` <: ``Exception``
---------------------------------------

``AssertionException`` is raised when an assertion fails.

======================================================== =================================
Method                                                   Description
======================================================== =================================
init()                                                   Construct AssertionException with empty message.
init(message: String)                                    Construct AssertionException with the given message.
======================================================== =================================

Methods
-------

======================================================== =================================
Method                                                   Description
======================================================== =================================
assertEqual<T>(a:T, b:T): Unit where T <: Equatable<T>   Assert a and b are equal.
assertTrue(b:Bool): Unit                                 Assert the input b is true.
======================================================== =================================
