# stats.continuous

A exponential continuous random variable.



**Notes**

----

The probability density function for `exponential` is:
$$
f(x, \lambda) = \lambda\exp(-\lambda x)
$$

for $x >= 0$, $\lambda > 0$.



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                                     |
| ------------------------------------------------------------ | ------------------------------------------------ |
| **exponentialPDF(x: Float64, lambda: Float64): Float64**     | Probability density function.                    |
| **exponentialCDF(x: Float64, lambda: Float64): Float64**     | Cumulative distribution function.                |
| **exponentialCDF(x1: Float64, x2: Float64,  lambda: Float64): Float64** | Cumulative distribution function between x1, x2. |
| **exponentialSample(lambda: Float64): Float64**              | Random variates.                                 |

