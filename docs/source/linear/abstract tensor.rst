class ``AbstractTensor<T>``
===========================

Member variables
----------------

========================= ============================
Member variable           Description
========================= ============================
dims: Array<Int64>        List of dimensions
========================= ============================

Methods
-------

===================== =================================
Method                Description
===================== =================================
getSize_ ()           Total size
getDims_ ()           List of dimensions
getType_ ()           Type of elements
===================== =================================

Description
-----------

.. _getSize:

.. function:: AbstractTensor.getSize()

    :return: Int64

    Return the size of the tensor. This is the product of dimensions
    of the tensor.

.. _getDims:

.. function:: AbstractTensor.getDims()

    :return: Array<Int64>

    Return the dimensions of the tensor, as a list of size of each
    dimension.

.. _getType:

.. function:: AbstractTensor.getType()

    :return: String

    Return the type of element of the tensor as a String.
