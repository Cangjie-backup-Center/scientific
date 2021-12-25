# stats.discrete

A binom discrete random variable.



**Notes**

----

The probability mass function for `binom` is:
$$
f(k) = \binom{n}{k} p^k (1-p)^{n-k}
$$

for $k \in \{0, 1, \dots, n\}$, $0 \leq p \leq 1$.



**Examples**

---



**Methods**

---

| **method**                                            | introduction                      |
| ----------------------------------------------------- | --------------------------------- |
| **binomPDF(k: Int64, n: Int64, p: Float64): Float64** | Probability density function.     |
| **binomCDF(x: Int64, n: Int64, p: Float64): Float64** | Cumulative distribution function. |
| **binomSample(p: Float64, n: Int64): Int64**          | Random variates.                  |

