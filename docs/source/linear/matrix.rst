class ``Matrix``
================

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

.. _Matrix.zeros:

.. _transpose:
