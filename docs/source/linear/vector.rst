class ``Vector<T>``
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
init(size[, f])            Initialize
init(a)                    Initialize from array
zeros(size)                Zero vector
========================== =================================

Description
-----------

.. _Vector.init:

.. function:: Vector.init(size)

    :param size: ``Int64``

    Initialize the vector with given size. The elements of the
    vector are *not* initialized.

.. function:: Vector.init(size, f)

    :param size: ``Int64``
    :param f: ``(Int64) -> T``

    Initialize the vector with given size. Each element of the
    vector are initialized by calling function ``f`` on the index.

.. function:: Vector.init(a)

    :param a: ``Array<T>``

    Initialize the vector by copying content from array ``a``.

.. _Vector.zeros:

.. function:: Vector.zeros(size)

    :param size: ``Int64``
    :return: ``Vector<T>``

    Return a vector with given size, initialized by the value 0.
