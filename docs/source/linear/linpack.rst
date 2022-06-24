Linpack functions
=================

We provide ways to call Linpack functions through the linear algebra API in Cangjie.


Methods
-------

============================ =================================
Method                       Description
============================ =================================
dchdc(a)                     Cholesky decomposition
dchex(a, k, l, job)          Update of Cholesky decomposition
dgefa(a, ipvt)               Factorization of general matrix
dgesl(a, b, ipvt, job)       Solving linear equations for general matrix
dpbdi(a, m, det)             Determinant of symmetric banded matrix
dpbfa(a, m)                  Factorization of symmetric banded matrix
dpbsl(a, m, b)               Solving linear equations for symmetric banded matrix
dpofa(a)                     Factorization of symmetric positive-definite matrix
dpodi(a, det, job)           Solving linear equations for symmetric positive-definite matrix
============================ =================================

Description
-----------

.. _dchdc:

.. _dchex:

.. _dgefa:

.. _dgesl:

.. _dpbdi:

.. _dpbfa:

.. _dpbsl:

.. _dpofa:

.. _dpodi:
