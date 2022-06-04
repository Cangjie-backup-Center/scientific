Function Plot
=============

Methods
-------

========================================================================================================================================================================================= ================================================================================
Method                                                                                                                                                                                    Description
========================================================================================================================================================================================= ================================================================================
fplot(f: (Float64)->Float64, start: Float64, end: Float64, mesh_density!:Int64 = 500, line_spec!:String = "")                                                                             Plot a line with given function f(x), with given range of y and mesh density.
fplot(f: (Float64)->Float64, line_spec!:String = "")                                                                                                                                      Plot a line with given function f(x).
fplot(fx: (Float64)->Float64, fy: (Float64)->Float64, start: Float64, end: Float64, mesh_density!:Int64 = 500, line_spec!:String = "")                                                    Plot a line with given function; fx, fy are functions with variable t.
fimplicit(f: (Float64, Float64)->Float64, startx!:Float64 = -5.0, endx!:Float64 = 5.0, starty!:Float64 = -5.0, endy!:Float64 = 5.0, mesh_density!:Int64 = 100, line_spec!:String = "")    Plot a line with given implicit funtion like f(x, y) = x + y.
========================================================================================================================================================================================= ================================================================================
