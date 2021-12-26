# stats.continuous

A uniform continuous random variable.



**Notes**

----

The probability density function for `uniform` is:
$$
f(x)=\left\{\begin{matrix}
\frac{1}{b-a} & ,a\leq x\leq b\\ 
0 & ,others
\end{matrix}\right.
$$





**Examples**

---



**Methods**

---

| **method**                                                   | introduction                         |
| ------------------------------------------------------------ | ------------------------------------ |
| **uniformSample(): Float64**                                 | Random variates.                     |
| **nextUniformFloat64(m: Random, start: Float64, end: Float64): Float64** | Random variates between start , end. |



