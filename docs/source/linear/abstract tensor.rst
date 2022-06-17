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
size_ ()              Total size
shape_ ()             List of dimensions
dtype_ ()             Type of elements
===================== =================================

Description
-----------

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
