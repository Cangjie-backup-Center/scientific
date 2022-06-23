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
   blas
   lapack
   benchmarks

Coverage
--------

The following tables show coverage with respect to ``numpy`` and
``scipy.linalg`` library.

**Total**: 49/118 (target: 50 by June, 85 by September)

NumPy array creation (14/15)
****************************

====================== ===============================
Python Function        Link
====================== ===============================
empty                  :ref:`empty <empty>`
zeros                  :ref:`zeros <zeros>`
full                   :ref:`vector <vector>`, :ref:`matrix <matrix>`, :ref:`tensor <tensor>`
array                  :ref:`vector <vector>`, :ref:`matrix <matrix>`, :ref:`tensor <tensor>`
eye                    :ref:`eye <eye>`
diag                   :ref:`diag <diag>`
arange                 :ref:`arange <arange>`
linspace               :ref:`linspace <linspace>`
logspace               :ref:`logspace <logspace>`
geomspace              :ref:`geomspace <geomspace>`
meshgrid               :ref:`meshgrid <meshgrid>`
tri                    :ref:`tri <tri>`
tril                   :ref:`tril <tril>`
triu                   :ref:`triu <triu>`
vander
====================== ===============================

NumPy array manipulation (5/15)
*******************************

====================== ===============================
Python Function        Link
====================== ===============================
shape                  :ref:`shape <shape>`
dtype                  :ref:`dtype <dtype>`
size                   :ref:`size <size>`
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

SciPy Basics (15/22)
********************

====================== ===============================
Python Function        Link
====================== ===============================
inv                    :ref:`matInv <matInv>` :ref:`dgetri <dgetri>`
solve                  :ref:`dgesl <dgesl>` :ref:`dgesv <dgesv>`
solve_banded           :ref:`solve_banded <solve_banded>`
solveh_banded          :ref:`dpbsl <dpbsl>`
solve_circulant
solve_triangular       :ref:`solve_triangular <solve_triangular>`
solve_toeplitz
matmul_toeplitz
det                    :ref:`matDet <matDet>`
norm                   :ref:`norm <norm>`
lstsq                  :ref:`lstsq <lstsq>`
pinv                   :ref:`pinv <pinv>`
pinv2                  deprecated
pinvh
kron                   :ref:`kron <kron>`
khatri_rao
orthogonal_procrustes  :ref:`orthogonalProcrustes <orthogonalProcrustes>`
matrix_balance
subspace_angles        :ref:`subspaceAngles <subspaceAngles>`
bandwidth              :ref:`bandwidth <bandwidth>`
issymmetric            :ref:`issymmetric <issymmetric>`
ishermitian            :ref:`ishermitian <ishermitian>`
====================== ===============================

Eigenvalue Problems (2/8)
*************************

====================== ===============================
Python Function        Link
====================== ===============================
eig                    :ref:`eig <eig>`
eigvals                :ref:`eigvals <eigvals>`
eigh
eigvalsh
eig_banded
eigvals_banded
eigh_tridiagonal
eigvalsh_tridiagonal
====================== ===============================

Decompositions (13/28)
**********************

====================== ===============================
Python Function        Link
====================== ===============================
lu                     :ref:`dgetrf <dgetrf>`
lu_factor              :ref:`dgetrf <dgetrf>`
lu_solve
svd                    :ref:`svd <svd>`
svdvals                :ref:`svdvals <svdvals>`
diagsvd                :ref:`diagsvd <diagsvd>`
orth                   :ref:`orth <orth>`
null_space             :ref:`nullSpace <nullSpace>`
ldl
cholesky               :ref:`cholesky <cholesky>`
cholesky_banded
cho_factor             :ref:`choFactor <choFactor>`
cho_solve              :ref:`choSolve <choSolve>`
choSolve_banded
polar                  :ref:`polar <polar>`
qr                     :ref:`dgeqrf <dgeqrf>`
qr_multiply            :ref:`dormqr <dormqr>`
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
