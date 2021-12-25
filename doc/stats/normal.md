# stats.normal

A normal continuous random variable.



**Notes**

----

The probability density function for `Standard normal distribution` is:
$$
f(x) = \frac{\exp(-x^2/2)}{\sqrt{2\pi}}
$$

for a real number $x$.



The probability density function for `normal distribution` is:
$$
f(x)=\frac{1}{\sqrt{2\pi}\sigma}e^{-(x-\mu)^{2}/2\sigma^{2}}
$$
for $-\infin < \mu < \infin $, $\sigma > 0$.



**Examples**

---



**Methods**

---

| **method**                                                   | introduction                                                 |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| **normalPDF(x: Float64): Float64**                           | Probability density function of the standard normal distribution. |
| **normalCDF(x: Float64): Float64**                           | Cumulative distribution function of the standard normal distribution. |
| **normalPPF(x: Float64): Float64**                           | Percent point function of the standard normal distribution.  |
| **normalSampleFloat64(m: Random): Float64**                  | Sampling from the standard normal distribution.              |
| **normalPDF(x: Float64, mean: Float64, std: Float64): Float64** | Probability density function of the general normal distribution. |
| **normalCDF(x: Float64, mean: Float64, std: Float64): Float64** | Cumulative distribution function of the general normal distribution. |
| **normalPPF(x: Float64, mean: Float64, std: Float64): Float64** | Percent point function of the general normal distribution.   |
| **normalSampleFloat64(m: Random, mean: Float64, std: Float64): Float64** | Sampling from the general normal distribution                |
| **truncNormalPDF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64** | Probability density function for truncated normal distribution |
| **truncNormalCDF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64** | Cumulative density function for truncated normal distribution |
| **truncNormalPPF(x: Float64, mean: Float64, std: Float64, start: Float64, end: Float64): Float64** | Percentage point function (inverse of cdf) for truncated normal distribution |
| **truncNormalSampleFloat64(m: Random, mean: Float64, std: Float64, start: Float64, end: Float64): Float64** | Sampling from the truncated normal distribution              |

