# stats.discrete

A poisson discrete random variable.



**Notes**

----

The probability mass function for `poisson` is:
$$
f(k) = \exp(-\mu) \frac{\mu^k}{k!}
$$

for $k \ge 0$ .



**Examples**

---



**Methods**

---

| **method**                                         | introduction                      |
| -------------------------------------------------- | --------------------------------- |
| **poissonPDF(lambda: Float64, x: Int64): Float64** | Probability density function.     |
| **poissonCDF(lambda: Float64, x: Int64): Float64** | Cumulative distribution function. |
| **poissonSample(k: Float64): Int64**               | Random variates.                  |

