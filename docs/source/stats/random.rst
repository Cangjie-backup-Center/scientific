Random number generation
========================

We implement random number generation by calling the mt19937 library, which
implements the Mersenne Twister algorithm. This is the same library used by
numpy for random number generation.

Examples
--------

::

    import stats.random.*
    var m: Random = Random()
    m.setSeed(2)
    let x:UInt32 = m.next32()


class ``Random``
----------------

This class encapsulates the state of the mt19937 algorithm.

Methods
-------

======================== ===========
Method                   Description
======================== ===========
init()                   Initialization.
setSeed(s: UInt32): Unit Set random seeds for random variables.
next64(): UInt64         Generate random UInt64.
next32(): UInt32         Generate random UInt32.
nextDouble(): Float64    Generate random Float64.
======================== ===========
