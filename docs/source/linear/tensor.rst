Tensors
=======

Tensors are :math:`n`-dimensional arrays of numbers. A tensor can have multiple
dimensions, with dimension 1, 2, ... for vectors, matrices, etc. Regardless of
dimension, each tensor keeps its data in a contiguous block of memory, and
maintains the address of that block.

class ``AbstractTensor<T>``
---------------------------

Member variables
^^^^^^^^^^^^^^^^

========================= ============================
Member variable           Description
========================= ============================
dims: Array<Int64>        List of dimensions
========================= ============================

Methods
^^^^^^^

===================== =================================
Method                Description
===================== =================================
size_ ()              Total size
shape_ ()             List of dimensions
dtype_ ()             Type of elements
===================== =================================

Description
^^^^^^^^^^^

.. _size:

.. function:: size()

    :return: Int64

    Return the size of the tensor. This is the product of dimensions
    of the tensor.

.. _shape:

.. function:: shape()

    :return: Array<Int64>

    Return the dimensions of the tensor, as a list of size of each
    dimension.

.. _dtype:

.. function:: dtype()

    :return: String

    Return the type of element of the tensor as a String.

class ``Vector<T>`` <: ``AbstractTensor<T>``
--------------------------------------------

Member variables
^^^^^^^^^^^^^^^^

========================== =================================
Member variable            Description
========================== =================================
ptr: CPointer<T>           Address of data
========================== =================================

Methods
^^^^^^^

========================== =================================
Method                     Description
========================== =================================
copy()                     Make a copy of the vector
operator []                Element access and update
apply(f)                   Apply a function
filter(f)                  Filter by a condition
operator +(right)          Addition element-wise or by a scalar
operator -(right)          Addition element-wise or by a scalar
operator \*(right)         Multiplication element-wise or by a scalar
dot(a)                     Dot product
toArray()                  Convert to array
toMatrix()                 Convert to Matrix
========================== =================================

class ``Matrix<T>`` <: ``AbstractTensor<T>``
--------------------------------------------

Member variables
----------------

========================== =================================
Member variable            Description
========================== =================================
ptr: CPointer<T>           Address of data
========================== =================================

Methods
-------

========================== =================================
Method                     Description
========================== =================================
getRows()                  Number of rows
getCols()                  Number of columns
isSquare()                 Test for square matrix
copy()                     Make a copy of the matrix
operator []                Element access and update
operator +(right)          Addition element-wise
operator -(right)          Subtraction element-wise
operator \*(right)         Multiplication by a scalar
apply(f)                   Apply a function
transpose()                Transpose of a matrix
toVector()                 Convert to vector
========================== =================================

Description
-----------

.. _transpose:

.. function:: Matrix.transpose()

    :return: ``Matrix<T>``

    Return the transpose of the matrix.

class ``Tensor<T>`` <: ``AbstractTensor<T>``
--------------------------------------------

Member variables
^^^^^^^^^^^^^^^^

========================== =================================
Member variable            Description
========================== =================================
ptr: CPointer<T>           Address of data
========================== =================================

Methods
^^^^^^^

=========================== =================================
Method                      Description
=========================== =================================
get(index)                  Access i'th element of the tensor
set(index, value)           Write i'th element of the tensor
copy()                      Make a copy of the tensor
toIndex(i)                  Convert integer index to array index
fromIndex(index)            Convert array index to integer index
operator []                 Element access and update
asMatrix()                  Convert to matrix
apply()                     Apply a function
=========================== =================================
