# stats.continuous

A laplace continuous random variable.



**Notes**

----

The probability density function for `laplace` is:
$$
f(x, \lambda, \mu) = \frac{1}{2\lambda} \exp(-\frac{|x - \mu|}{\lambda})
$$

for a real number $x$, and $\lambda > 0$, $\mu > 0$.



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                      |
| ------------------------------------------------------------ | --------------------------------- |
| **laplacePDF(x: Float64, $\lambda$: Float64, $\mu$: Float64): Float64** | Probability density function.     |
| **laplaceCDF(x: Float64, $\lambda$: Float64, $\mu$: Float64): Float64** | Cumulative distribution function. |
| **laplaceSample( $\lambda$: Float64, $\mu$: Float64): Float64** | Random variates.                  |

