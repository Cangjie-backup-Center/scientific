# stats.random

**Examples**

---

```c
import stats.random.*
var m: Random = Random()
m.setSeed(2)
let x:UInt32 = m.next32()
```



**Methods**

---

| **method**                | introduction                          |
| ------------------------- | ------------------------------------- |
| **setSeed(s: UInt32)**    | Set random seeds for random variables |
| **next64(): UInt64**      | Generate random UInt64                |
| **next32(): UInt32**      | Generate random UInt32                |
| **nextDouble(): Float64** | Generate random Float64               |

