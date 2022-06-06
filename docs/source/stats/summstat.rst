Summary statistics
==================

This module provides various summary statistics functions, such as mean, variance,
skew, kurtosis, etc, as well as order statistics functions, such as median and
percentile.

Examples
--------


Methods
-------

======================================================================== ===========
Method                                                                   Description
======================================================================== ===========
mean<T>(a: Tensor<T>): T where T <: Float<T>                             Average of a vector.
variance<T>(a: Tensor<T>): T where T <: Float<T>                         Variance of a vector.
covariance<T>(a: Tensor<T>, b: Tensor<T>): T where T <: Float<T>         Covariance of two vectors.
std<T>(a: Tensor<T>): T where T <: Float<T>  Skew of Array arr.          Standard deviation of a vector.
skew<T>(a: Tensor<T>): T where T <: Float<T>                             Skewness of a vector.
kurtosis<T>(a: Tensor<T>): T where T <: Float<T>                         Kurtosis of a vector.
middle<T>(a: Tensor<T>, begin: Int64, end: Int64): T where T <: Float<T> Median of a vector.
percentile<T>(a: Tensor<T>, percent: T): T where T <: Float<T>           Percentile of a vector.
======================================================================== ===========

Description
-----------

.. _skew:

.. _kurtosis:
