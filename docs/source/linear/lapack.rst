LAPACK functions
================

We provide ways to call LAPACK functions through the Tensor API in Cangjie.


Methods
-------

===================================================================================== =================================
Method                                                                                Description
===================================================================================== =================================
dchdc(a: Tensor<Float64>): Int64                                                      Cholesky decomposition
dchex(a: Tensor<Float64>, k: Int64, l: Int64, job: Int64): Unit                       Update of Cholesky decomposition
dgefa(a: Tensor<Float64>, ipvt: Tensor<Int64>): Int64                                 Factorization of general matrix
dgesl(a: Tensor<Float64>, b: Tensor<Float64>, ipvt: Tensor<Int64>, job: Int64): Unit  Solving linear equations for general matrix
dpbdi(a: Tensor<Float64>, m: Int64, det: Tensor<Float64>): Unit                       Determinant of symmetric banded matrix
dpbfa(a: Tensor<Float64>, m: Int64): Int64                                            Factorization of symmetric banded matrix
dpbsl(a: Tensor<Float64>, m: Int64, b: Tensor<Float64>): Unit                         Solving linear equations for symmetric banded matrix
dpofa(a: Tensor<Float64>): Int64                                                      Factorization of symmetric positive-definite matrix
dpodi(a: Tensor<Float64>, det: Tensor<Float64>, job: Int64): Unit                     Solving linear equations for symmetric positive-definite matrix
===================================================================================== =================================
