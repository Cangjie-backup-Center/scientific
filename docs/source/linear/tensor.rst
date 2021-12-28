Tensors
=======

class ``Tensor``
----------------

Tensors are :math:`n`-dimensional arrays of numbers. A tensor can have multiple
dimensions, with dimension 1, 2, ... for vectors, matrices, etc. Regardless of
dimension, each tensor keeps its data in a contiguous block of memory, and
maintains the address of that block.

Member variables
^^^^^^^^^^^^^^^^

=========================================================== =================================
Member variable                                             Description
=========================================================== =================================
ptr: Int64 = 0                                              Address to the block of memory allocated for the tensor.
dims: List<Int64>                                           List of dimensions.
=========================================================== =================================

Methods
^^^^^^^

=========================================================== =================================
Method                                                      Description
=========================================================== =================================
init(size: Int64)                                           Initialize a vector of given size.
init(size: Int64, f: (Int64) -> T)                          Initialize a vector of given size, with initial data specified by f.
init(rows: Int64, cols: Int64)                              Initialize a matrix of given number of rows and columns.
init(dims: List<Int64>)                                     Initialize a tensor with given list of dimensions.
isVector(): Bool                                            Return whether this is a vector.
isMatrix(): Bool                                            Return whether this is a matrix.
getSize(): Int64                                            Return number of elements in the tensor.
getDims(): List<Int64>                                      Return list of dimensions.
getType(): String                                           Return type of elements in the tensor.
toFloat64(): Tensor<Float64>                                Convert to a tensor with Float64 elements.
static fromList(a: List<T>): Tensor<T>                      Construct tensor from a list.
static fromMatrix(a: List<List<T>>): Tensor<T>              Construct tensor from a matrix.
get(index: Int64): T                                        Access i'th element of the tensor.
operator [](index: Int64): T                                Access i'th element of a vector.
operator [](index: Int64*Int64): T                          Access i,j'th element of a matrix.
operator [](index: List<Int64>): T                          Access element of tensor by list of indices.
set(index: Int64, value: T): Unit                           Write to i'th element of the tensor.
operator [](index: Int64, value: T): Unit                   Write to i'th element of a vector.
operator [](index: Int64*Int64, value: T): Unit             Write to i,j'th element of a matrix.
operator [](index: List<Int64>): Unit                       Write to element of tensor by list of indices.
subtensor(index: Int64): Tensor<T>                          Return subtensor of this at the given index.
~init()                                                     Destructor.
apply(f: (T) -> T): Tensor<T>                               Create a new tensor that is the result of applying function f to this.
=========================================================== =================================

Other methods
-------------

Methods
^^^^^^^

=============================================================================================================== =================================
Method                                                                                                          Description
=============================================================================================================== =================================
assertApproxEqual<T>(a:Tensor<T>, b:Tensor<T>, atol!:T = T.fromFloat(1e-7)): Unit                               Approximately equal between two tensors.
linspace<T>(start: T, stop: T, num!:Int64 = 100): Tensor<T> where T <: Float<T>                                 Returns vector of equally spaced values between start and stop.
randn(m: Random, size: Int64, mean: Float64, std: Float64): Tensor<Float64>                                     Generate random vector of given size from the normal distribution.
randn_trunc(m: Random, size: Int64, mean: Float64, std: Float64, start: Float64, end: Float64): Tensor<Float64> Generate random vector of given size from the truncated normal distribution.
=============================================================================================================== =================================
