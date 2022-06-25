Ordinary differential equations
===============================

Methods
-------

====================================================== ==============================
Method                                                 Description
====================================================== ==============================
solveIvp_ (fun, t0, t_bound, y0, method, atol, rtol)   Solve initial value problem
====================================================== ==============================

Description
-----------

.. _solveIvp:

.. function:: solveIvp(fun, t0, t_bound, y0, method, atol, rtol)

    :param fun: (Float64, Array<Float64>, Int64) -> Float64, specifies the ODE
    :param t0: initial time
    :param t_bound: maximum time for solving ODE
    :param y0: initial state
    :param method: method for solving ODE, ``rk45`` or ``rk23``
    :param atol: absolute error tolerance (currently unused)
    :param rtol: relative error tolerance (currently unused)
    :return: (Vector<Float64>, Array<Vector<Float64>>)

    Solve initial value problem. Currently implements Runge-Kutta method (RK45 and RK23).
