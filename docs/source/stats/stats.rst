Statistics
==========

The statistics part of the library contains APIs for random number
generation, probability distributions, and summary statistics.

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   random
   summstat
   normal
   continuous/continuous
   discrete/discrete
   multivariate/multivariate
   correlation
   stattest

Coverage
--------

The following tables show coverage with respect to ``numpy`` and
``scipy.stat`` library. Functions in ``numpy`` are preceded by ``np.``.
Other functions are from ``scipy.stat``.

Total: 86/222 (target: 80 by June, 130 by September)

Continuous distributions (45/102)
*********************************

====================== ===============================
Python Function        Link
====================== ===============================
alpha                  :doc:`continuous/alpha`
anglit                 :doc:`continuous/anglit`
arcsine                :doc:`continuous/arcsine`
argus                  :doc:`continuous/argus`
beta                   :doc:`continuous/beta`
betaprime              :doc:`continuous/betaprime`
bradford               :doc:`continuous/bradford`
burr                   :doc:`continuous/burr`
burr12                 :doc:`continuous/burr12`
cauchy                 :doc:`continuous/cauchy`
chi                    :doc:`continuous/chi`
chi2                   :doc:`continuous/chisq`
cosine                 :doc:`continuous/cosine`
crystalball            :doc:`continuous/crystalball`
dgamma                 :doc:`continuous/dgamma`
dweibull               :doc:`continuous/dweibull`
erlang                 :doc:`continuous/erlang`
expon                  :doc:`continuous/exponential`
exponnorm              :doc:`continuous/exponnorm`
exponweib              :doc:`continuous/exponweib`
exponpow               :doc:`continuous/exponpow`
f                      :doc:`continuous/f`
fatiguelife            :doc:`continuous/fatiguelife`
fisk                   :doc:`continuous/fisk`
foldcauchy             :doc:`continuous/foldcauchy`
foldnorm               :doc:`continuous/foldnorm`
genlogistic            :doc:`continuous/genlogistic`
gennorm                :doc:`continuous/gennorm`
genpareto
genexpon               :doc:`continuous/genexpon`
genextreme             :doc:`continuous/genextreme`
gausshyper             :doc:`continuous/gausshyper`
gamma                  :doc:`continuous/gamma`
gengamma               :doc:`continuous/gengamma`
genhalflogistic        :doc:`continuous/genhalflogistic`
genhypergolic
geninvgauss
gilbrat                :doc:`continuous/gilbrat`
gompertz               :doc:`continuous/gompertz`
gumbel_r               :doc:`continuous/gumbel_r`
gumbel_l               :doc:`continuous/gumbel_l`
laplace                :doc:`continuous/laplace`
lognorm                :doc:`continuous/lognormal`
norm                   :doc:`normal`
rayleigh               :doc:`continuous/rayleigh`
t                      :doc:`continuous/t`
truncnorm              :doc:`normal`
uniform                :doc:`continuous/uniform`
====================== ===============================

Multivariate distributions (6/12)
*********************************

====================== ===============================
Python Function        Link                           
====================== ===============================
multivariate_normal    :doc:`multivariate/multinorm`
matrix_normal          :doc:`multivariate/matrixnormal`
dirichlet              :doc:`multivariate/dirichlet`
wishart                :doc:`multivariate/wishart`
invwishart             :doc:`multivariate/invwishart`
multinomial            :doc:`multivariate/multinomial`
special_ortho_group
ortho_group
unitary_group
random_correlation
multivariate_t
multivariate_hypergeom
====================== ===============================

Discrete distributions (3/19)
*****************************

======================== ===============
Python Function          Link
======================== ===============
bernoulli
betabinom
binom                    :doc:`discrete/binom`
boltzmann
dlaplace
geom                     :doc:`discrete/geom`
hypergeom
logser
nbinom
nchypergeom_fisher
nchypergeom_wallenius
nchypergeom
planck
poisson                  :doc:`discrete/poisson`
randint
skellam
yulesimon
zipf
zipfian
======================== ===============


Summary statistics (18/31)
**************************

======================== ===============
Python Function          Link
======================== ===============
np.mean                  :ref:`mean <mean>`
np.variance              :ref:`variance <variance>`
np.std                   :ref:`std <std>`
np.covariance            :ref:`covariance <covariance>`
describe
gmean                    :ref:`gmean <gmean>`
hmean                    :ref:`hmean <hmean>`
kurtosis                 :ref:`kurtosis <kurtosis>`
mode
moment                   :ref:`moment <moment>`
skew                     :ref:`skew <skew>`
kstat                    :ref:`kstat <kstat>`
kstatvar                 :ref:`kstatvar <kstatvar>`
tmean                    :ref:`tmean <tmean>`
tvar                     :ref:`tvar <tvar>`
tmin                     :ref:`tmin <tmin>`
tmax                     :ref:`tmax <tmax>`
tstd                     :ref:`tstd <tstd>`
tsem                     :ref:`tsem <tsem>`
variation                :ref:`variation <variation>`
find_repeats
trim_mean
gstd
iqr
sem
bayes_mvs
mvsdist
entropy
differential_entropy
median_abs_derivation
bootstrap
======================== ===============

Frequency statistics (/8)
*************************

======================== ===============
Python Function          Link
======================== ===============
cumfreq
itemfreq                 deprecated
percentileofscore
scoreatpercentile        to be deprecated
relfreq
binned_statistic
binned_statistic_2d
binned_statistic_dd
======================== ===============


Correlation functions (1/12)
****************************

======================== ===============
Python Function          Link
======================== ===============
f_oneway
alexandergovern
pearsonr                 :ref:`pearsonr <pearsonr>`
spearmanr
pointbiserialr
kendalltau
weightedtau
somersd
linregress
siegelslopes
theilslopes
multiscale_graphcorr
======================== ===============

Statistical tests (13/38)
*************************

======================== ===============
Python Function          Link
======================== ===============
ttest_1samp              :ref:`ttest1Samp <ttest1Samp>`
ttest_ind                :ref:`ttestInd <ttestInd>`
ttest_ind_from_stats     :ref:`ttestIndFromStats <ttestIndFromStats>`
ttest_rel                :ref:`ttestRel <ttestRel>`
chisquare                :ref:`chisquare <chisquare>`
cramervonmises
cramervonmises_2samp
power_divergence         :ref:`powerDivergence <powerDivergence>`
kstest
ks_1samp
ks_2samp
epps_singleton_2samp
mannwhitneyu             :ref:`mannwhitneyu <mannwhitneyu>`
tiecorrect               :ref:`tiecorrect <tiecorrect>`
rankdata                 :ref:`rankdata <rankdata>`
ranksums                 :ref:`ranksums <ranksums>`
wilcoxon                 :ref:`wilcoxon <wilcoxon>`
kruskal                  :ref:`kruskal <kruskal>`
friedmanchisquare        :ref:`friedmanchisquare <friedmanchisquare>`
brunnermunzel
combine_pvalues
jarque_bera
page_trend_test
permutation_test
tukey_hsd
ansari
bartlett
levene
shapiro
anderson
anderson_ksamp
binomtest
fligner
median_test
mood
skewtest
kurtosistest
normaltest
======================== ===============
