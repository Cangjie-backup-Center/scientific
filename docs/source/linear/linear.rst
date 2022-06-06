Linear algebra
==============

The linear algebra part of the library contains definition of tensors
(:math:`n`-dimensional arrays), as well as functions for working with
matrices.

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   abstract tensor
   vector
   matrix
   tensor
   linalg
   lapack
   benchmarks

Coverage
--------

The following tables show coverage with respect to ``numpy`` and
``scipy.linalg`` library.

Total: /113 (target: June 50, September 85)

NumPy array creation (/12)
**************************

====================== ===============================
Python Function        Link
====================== ===============================
empty                  :ref:`Vector.init <Vector.init>` :ref:`Matrix.init <Matrix.init>`
eye                    :ref:`eye <eye>`
zeros                  :ref:`Vector.zeros <Vector.zeros>` :ref:`Matrix.zeros <Matrix.zeros>`
arange
linspace               :ref:`linspace <linspace>`
logspace               :ref:`logspace <logspace>`
geomspace
meshgrid
diag                   :ref:`diag <diag>`
tri
tril
triu
====================== ===============================

NumPy array manipulation (/13)
******************************

====================== ===============================
Python Function        Link
====================== ===============================
shape                  :ref:`getDims <getDims>`
dtype                  :ref:`getType <getType>`
size                   :ref:`getSize <getSize>`
reshape
flatten                :ref:`flatten <flatten>`
transpose              :ref:`transpose <transpose>`
concatenate
stack
vstack
hstack
dstack
split
dsplit
hsplit
vsplit
====================== ===============================

SciPy Basics (/22)
******************

====================== ===============================
Python Function        Link
====================== ===============================
inv                    :ref:`matInv <matInv>`
solve
solve_banded
solveh_banded
solve_circulant
solve_triangular
solve_toeplitz
matmul_toeplitz
det                    :ref:`matDet <matDet>`
norm
lstsq
pinv
pinv2
pinvh
kron
khatri_rao
orthogonal_procrustes
matrix_balance
subspace_angles
bandwidth
issymmetric
ishermitian
====================== ===============================

Eigenvalue Problems (/8)
************************

====================== ===============================
Python Function        Link
====================== ===============================
eig
eigvals
eigh
eigvalsh
eig_banded
eigvals_banded
eigh_tridiagonal
eigvalsh_tridiagonal
====================== ===============================

Decompositions (/28)
********************

====================== ===============================
Python Function        Link
====================== ===============================
lu
lu_factor
lu_solve
svd
svdvals
diagsvd
orth
null_space
ldl
cholesky               :ref:`cholesky <cholesky>`
cholesky_banded
cho_factor
cho_solve
cho_solve_banded
polar
qr
qr_multiply
qr_update
qr_delete
qr_insert
rq
qz
ordqz
schur
rsf2csf
hessenberg
cdf2rdf
cossin
====================== ===============================

Matrix Functions (/14)
**********************

========================== ===============================
Python Function            Link
========================== ===============================
expm
logm
cosm
sinm
tanm
coshm
sinhm
tanhm
signm
sqrtm
funm
expm_frechet
expm_cond
fractional_matrix_power
========================== ===============================

Special Matrices (/16)
**********************

========================== ===============================
Python Function            Link
========================== ===============================
block_diag
circulant
companion
convolution_matrix
dft
fiedler
fiedler_companion
hadamard
hankel
helmert
hilbert
invhilbert
leslie
pascal
invpascal
toeplitz
========================== ===============================
