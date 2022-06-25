Plotting
========

The plotting part of the library contains APIs for visualizing data. It is a wrapper
around `matplot++ library <https://alandefreitas.github.io/matplotplusplus/>`_,
which is itself a wrapper of matplotlib in Python.

.. toctree::
   :maxdepth: 1
   :caption: Contents:

   general

   line plot
   line plot 3d
   stairs
   errorbars
   area
   loglog
   semilog
   function plot
   function plot 3d
   implicit function

   hist
   box plot
   scatter plot
   scatter plot 3d
   binned scatter
   plotmatrix
   parallelplot
   pie
   heatmap
   wordcloud

   surface
   surface contour
   mesh
   mesh contour
   mesh curtain
   function surface
   function mesh
   waterfall
   fence
   ribbon

   pareto
   stem
   stem 3d

   contour
   filled contour
   function contour

   imshow

Coverage (plot types)
---------------------

The following tables keep track of current progress with respect to collection
of examples in the matplot++ library, categorized by plot types.

**Total:** plot types 38/55, examples 197/314

Line Plots (11/11)
******************

================= ========= ====== ========================
Plot Type         Method    72/72  Link                    
================= ========= ====== ========================
Line Plot         plot      12/12  :doc:`line plot`        
Line Plot 3D      plot3     10/10  :doc:`line plot 3d`     
Stairs            stairs    10/10  :doc:`stairs`           
Error Bars        errorbar  10/10  :doc:`errorbars`        
Area              area      4/4    :doc:`area`             
Loglog Plot       loglog    9/9    :doc:`loglog`           
Semilogx Plot     semilogx  1/1    :doc:`semilog`          
Semilogy Plot     semilogy  1/1    :doc:`semilog`          
Function Plot     fplot     6/6    :doc:`function plot`    
Function Plot 3D  fplot3    5/5    :doc:`function plot 3d` 
Implicit function fimplicit 4/4    :doc:`implicit function`
================= ========= ====== ========================

Data Distribution (10/10)
*************************

==================== ============ ===== ============
Plot Type            Method       30/64 Link
==================== ============ ===== ============
Histogram            hist         3/15  :doc:`hist`
Boxplot              boxplot      3/3   :doc:`box plot`
Scatter Plot         scatter      8/8   :doc:`scatter plot`
Scatter Plot 3D      scatter3     2/7   :doc:`scatter plot 3d`
Binned Scatter Plots binscatter   2/7   :doc:`binned scatter`
Plot Matrix          plotmatrix   1/4   :doc:`plotmatrix`
Parallel Coordinates parallelplot 2/3   :doc:`parallelplot`
Pie Chart            pie          6/6   :doc:`pie`
Heatmap              heatmap      2/7   :doc:`heatmap`
Word Cloud           wordcloud    1/4   :doc:`wordcloud`
==================== ============ ===== ============

Discrete Data (3/4)
*******************

================ ========== ====== ============
Plot Type        Method     23/37  Link
================ ========== ====== ============
Bar Plot         bar        /13
Pareto Chart     pareto     3/4    :doc:`pareto`
Stem Plot        stem       9/9    :doc:`stem`
Stem Plot 3D     stem3      11/11  :doc:`stem 3d`
================ ========== ====== ============

Contour Plots (3/3)
*******************

================ ========= ====== ============
Type             Method    25/25  Link
================ ========= ====== ============
Contour          contour   8/8    :doc:`contour`
Filled Contour   contourf  6/6    :doc:`filled contour`
Function Contour fcontour  11/11  :doc:`function contour`
================ ========= ====== ============

Geography (/4)
**************

================ ======
Type             /12
================ ======
Geobubble        /2
Geodensityplot   /1
Geoplot          /7
GeoScatter       /2
================ ======


Graphs (/2)
***********

================ ======
Type             /9
================ ======
Digraph          /3
Graph            /6
================ ======

Images (1/3)
************

================ ========= ====== ==========
Type             Method    4/20   Link
================ ========= ====== ==========
Image Show       imshow    4/11   :doc:`imshow`
Image Matrix               /3
Scaled Image               /6
================ ========= ====== ==========

Polar Plots (/5)
****************

================ ======
Type             /23
================ ======
Compass          /2
Ezpolar          /2
Polarhistogram   /5
PolarPlot        /8
PlotScatter      /6
================ ======

Surfaces (10/10)
****************

==================== ========= ====== ==========
Type                 Method    43/43  Link
==================== ========= ====== ==========
Surface              surf      6/7    :doc:`surface`
Surface with Contour surfc     4/4    :doc:`surface contour`
Mesh                 mesh      4/4    :doc:`mesh`
Mesh with Contour    meshc     3/3    :doc:`mesh contour`
Mesh with Curtain    meshz     3/3    :doc:`mesh curtain`
Function Surface     fsurf     8/8    :doc:`function surface`
Function Mesh        fmesh     4/4    :doc:`function mesh`
Waterfall            waterfall 3/3    :doc:`waterfall`
Fence                fence     3/3    :doc:`fence`
Ribbon               ribbon    4/4    :doc:`ribbon`
==================== ========= ====== ==========

Vector Fields (/3)
******************

================ ======
Type             /9
================ ======
Feather          /1
Quiver           /6
Quiver3          /2
================ ======

Coverage (plot settings)
------------------------

The following tables keep track of current progress with respect to collection
of examples in the matplot++ library, categorized by plot settings.

Annotations
***********

================ ======
Type             /21
================ ======
Arrow            /2
Ellipse          /1
Fill             /1
Line             /1
Rectangle        /5
Text             /8
Textarrow        /2
TextBox          /1
================ ======

Appearance
**********

================ ======
Type             /202
================ ======
Axes             /4
Axis             /8
Box              /3
Xlim             /6
Ylim             /6
Zlim             /6
Lighting         /6
View             /6
Cla              /3
Colorbar         /7
Colormap         /9
Rgbplot          /2
Figure           /3
Grid             /4
Xtickangle       /3
Xtickformat      /5
Xticklabels      /4
Xticks           /8
Ytickangle       /3
Ytickformat      /5
Yticklabels      /4
Yticks           /8
Ztickformat      /5  
Zticks           /6
Legend           /9
Sgtitle          /2
Title            /8
Xlabel           /8
Ylabel           /8
Zlabel           /3
Line Spec        /1
Colororder       /7
Hold             /4
SubPlot          /13
Tiledlayout      /8
Yyaxis           /7
================ ======

