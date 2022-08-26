Linear algebra
==============

The linear algebra part of the library contains definition of tensors
(:math:`n`-dimensional arrays), as well as functions for working with
matrices.

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   tensor
   linalg
   benchmarks

Coverage
--------

The following tables show coverage with respect to ``numpy`` and
``scipy.linalg`` library.

**Total**: 67/117 (target: 85 by September)

NumPy array creation (15/15)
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
vander                 :ref:`vander <vander>`
====================== ===============================

NumPy array manipulation (6/15)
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
concatenate            :ref:`concat <concat>`
stack
vstack
hstack
dstack
split
dsplit
hsplit
vsplit
====================== ===============================

SciPy Basics (15/21)
********************

====================== ===============================
Python Function        Link
====================== ===============================
inv                    :ref:`inv <inv>`
solve                  :ref:`solve <solve>`
solve_banded           :ref:`solveBanded <solveBanded>`
solveh_banded          :ref:`solveHBanded <solveHBanded>`
solve_circulant
solve_triangular       :ref:`solveTriangular <solveTriangular>`
solve_toeplitz
matmul_toeplitz
det                    :ref:`det <det>`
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

Decompositions (15/28)
**********************

====================== ===============================
Python Function        Link
====================== ===============================
lu                     :ref:`lu <lu>`
lu_factor              :ref:`luFactor <luFactor>`
lu_solve               :ref:`luSolve <luSolve>`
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
qr                     :ref:`qr <qr>`
qr_multiply            :ref:`qrMultiply <qrMultiply>`
qr_update
qr_delete
qr_insert
rq
qz
ordqz
schur                  :ref:`schur <schur>`
rsf2csf
hessenberg
cdf2rdf
cossin
====================== ===============================

Matrix Functions (7/14)
***********************

========================== ===============================
Python Function            Link
========================== ===============================
expm                       :ref:`expm <expm>`
logm
cosm                       :ref:`cosm <cosm>`
sinm                       :ref:`sinm <sinm>`
tanm                       :ref:`tanm <tanm>`
coshm                      :ref:`coshm <coshm>`
sinhm                      :ref:`sinhm <sinhm>`
tanhm                      :ref:`tanhm <tanhm>`
signm
sqrtm
funm
expm_frechet
expm_cond
fractional_matrix_power
========================== ===============================

Special Matrices (7/16)
***********************

========================== ===============================
Python Function            Link
========================== ===============================
block_diag
circulant                  :ref:`circulant <circulant>`
companion                  :ref:`companion <companion>`
convolution_matrix
dft
fiedler                    :ref:`fiedler <fiedler>`
fiedler_companion
hadamard
hankel                     :ref:`hankel <hankel>`
helmert
hilbert                    :ref:`hilbert <hilbert>`
invhilbert
leslie                     :ref:`leslie <leslie>`
pascal                     :ref:`pascal <pascal>`
invpascal
toeplitz
========================== ===============================
