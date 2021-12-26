# stats.discrete

A geom discrete random variable.



**Notes**

----

The probability mass function for `geom` is:
$$
f(k) = (1-p)^{k-1} p
$$

for $k \ge 1$, $0 \leq p \leq 1$.



**Examples**

---



**Methods**

---

| **method**                                 | introduction                      |
| ------------------------------------------ | --------------------------------- |
| **geomPDF(p: Float64, x: Int64): Float64** | Probability density function.     |
| **geomCDF(p: Float64, x: Int64): Float64** | Cumulative distribution function. |
| **geomSample(p: Float64): Int64**          | Random variates.                  |

