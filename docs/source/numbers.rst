Number system
=============

The number module defines interfaces that unifies different kinds of numbers.
Currently there is one root interface ``Number`` and two derived interfaces
``Integer`` and ``Float``. This is expected to be significantly expanded in the
future.

interface ``Number``
--------------------

``Number`` is intended to be the root interface of the number system. It contains
conversion from integers and to floating-point numbers, as well as methods for
working at pointer level.

Methods
^^^^^^^

=========================================================== =================================
Method                                                      Description
=========================================================== =================================
static fromInt(n: Int64): T                                 Convert from Int64.
toFloat64(): Float64                                        Convert to Float64.
static getSize(): UInt64                                    Returns the number of bytes used by this type.
static getType(): String                                    Returns the name of the type.
static readFromPtr(ptr: Int64): T                           Read a value of this type from a pointer.
static readFromPtr(ptr: Int64, offset: Int64): T            Read a value of this type from a pointer, plus an offset.
static writeToPtr(ptr: Int64, data: T): Unit                Write a value of this type to a pointer.
static writeToPtr(ptr: Int64, data: T, offset: Int64): Unit Write a value of this type to a pointer, plus an offset.
=========================================================== =================================

interface ``Integer`` <: ``Number``
-----------------------------------

``Integer`` inherits from ``Number``, containing operations for addition, subtraction
and multiplication.


Methods
^^^^^^^

=========================================================== =================================
Method                                                      Description
=========================================================== =================================
static abs(n:T): T                                          Take absolute value.
operator \+(right: T): T                                    Addition between integers.
operator \-(right: T): T                                    Subtraction between integers.
operator \*(right: T): T                                    Multiplication between integers.
=========================================================== =================================

Types implementing this interface
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

* ``Int8`` <: ``Integer``
* ``Int16`` <: ``Integer``
* ``Int32`` <: ``Integer``
* ``Int64`` <: ``Integer``

interface ``Float`` <: ``Number``
---------------------------------

``Float`` inherits from ``Number``, containing operations for all arithmetic and
comparison operators.

Methods
^^^^^^^

=========================================================== =================================
Method                                                      Description
=========================================================== =================================
static fromFloat(n:Float64): T                              Conversion from Float64.
static abs(n:T): T                                          Take absolute value.
operator \+(right: T): T                                    Addition between floats.
operator \-(right: T): T                                    Subtraction between floats.
operator \*(right: T): T                                    Multiplication between floats.
operator \/(right: T): T                                    Division between floats.
operator \<(right: T): Bool                                 Less-than between floats.
=========================================================== =================================

Types implementing this interface
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

* ``Float16`` <: ``Float``
* ``Float32`` <: ``Float``
* ``Float64`` <: ``Float``
