class ``Matrix<T>``
===================

Extends ``AbstractTensor<T>``.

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
init(rows, cols[, f])      Initialize
init(a)                    Initialize from array of arrays
zeros(rows, cols)          Zero matrix
transpose()                Transpose of a matrix
========================== =================================

Description
-----------

.. _Matrix.init:

.. function:: Matrix.init(rows, cols)

    :param rows: ``Int64``
    :param cols: ``Int64``

    Initialize the matrix with given number of rows and columns.
    The elements of the matrix are *not* initialized.

.. function:: Matrix.init(rows, cols, f)

    :param rows: ``Int64``
    :param cols: ``Int64``
    :param f: ``(Int64, Int64) -> T``

    Initialize the matrix with given number of rows and columns.
    Each element of the matrix are initialized by calling function
    ``f`` on the two indices.

.. function:: Matrix.init(a)

    :param a: ``Array<Array<T>>``

    Initialize the matrix by copying content from array of arrays ``a``.
    Each array in ``a`` must be of the same size.

.. _Matrix.zeros:

.. function:: Matrix.zeros(size)

    :param rows: ``Int64``
    :param cols: ``Int64``
    :return: ``Matrix<T>``

    Return a matrix with given number of rows and columns,
    initialized by the value 0.

.. _transpose:

.. function:: Matrix.transpose()

    :return: ``Matrix<T>``

    Return the transpose of the matrix.
