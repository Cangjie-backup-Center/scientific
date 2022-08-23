cmake_minimum_required(VERSION 3.15)
project(CJ_MATPLOT CXX C)

include(FetchContent)
FetchContent_Declare(matplotplusplus
        GIT_REPOSITORY https://gitee.com/megumin-h/matplotplusplus
        GIT_TAG origin/master)

set (CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIC")
set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fPIC")

FetchContent_GetProperties(matplotplusplus)
if(NOT matplotplusplus_POPULATED)
    FetchContent_Populate(matplotplusplus)
    add_subdirectory(${matplotplusplus_SOURCE_DIR} ${matplotplusplus_BINARY_DIR} EXCLUDE_FROM_ALL)
endif()

add_library(cjmat SHARED

    common.h
    common.cpp

    PlotTypes/LinePlots/lineplotwrapper.cpp
    PlotTypes/LinePlots/lineplotwrapper.h
    PlotTypes/LinePlots/lineplot3dwrapper.cpp
    PlotTypes/LinePlots/lineplot3dwrapper.h
    PlotTypes/LinePlots/areawrapper.cpp
    PlotTypes/LinePlots/areawrapper.h
    PlotTypes/LinePlots/stairswrapper.cpp
    PlotTypes/LinePlots/stairswrapper.h
    PlotTypes/LinePlots/loglogplotwrapper.cpp
    PlotTypes/LinePlots/loglogplotwrapper.h
    PlotTypes/LinePlots/semilogxywrapper.cpp
    PlotTypes/LinePlots/semilogxywrapper.h
    PlotTypes/LinePlots/functionplotwrapper.cpp
    PlotTypes/LinePlots/functionplotwrapper.h
    PlotTypes/LinePlots/errorbarwrapper.cpp
    PlotTypes/LinePlots/errorbarwrapper.h

    PlotTypes/DataDistribution/scatterwrapper.cpp
    PlotTypes/DataDistribution/scatterwrapper.h    
    PlotTypes/DataDistribution/histwrapper.cpp
    PlotTypes/DataDistribution/histwrapper.h
    PlotTypes/DataDistribution/boxwrapper.cpp
    PlotTypes/DataDistribution/boxwrapper.h
    PlotTypes/DataDistribution/scatter3wrapper.cpp
    PlotTypes/DataDistribution/scatter3wrapper.h
    PlotTypes/DataDistribution/binnedscatterwrapper.cpp
    PlotTypes/DataDistribution/binnedscatterwrapper.h
    PlotTypes/DataDistribution/plotmatrixwrapper.cpp
    PlotTypes/DataDistribution/plotmatrixwrapper.h
    PlotTypes/DataDistribution/piewrapper.cpp
    PlotTypes/DataDistribution/piewrapper.h
    PlotTypes/DataDistribution/parallelplotwrapper.cpp
    PlotTypes/DataDistribution/parallelplotwrapper.h
    PlotTypes/DataDistribution/wordcloud.cpp
    PlotTypes/DataDistribution/wordcloud.h

    PlotTypes/DiscreteData/barwrapper.cpp
    PlotTypes/DiscreteData/barwrapper.h
    PlotTypes/DiscreteData/paretowrapper.cpp
    PlotTypes/DiscreteData/paretowrapper.h
    PlotTypes/DiscreteData/stemplotwrapper.cpp
    PlotTypes/DiscreteData/stemplotwrapper.h
    PlotTypes/DiscreteData/stemplot3dwrapper.cpp
    PlotTypes/DiscreteData/stemplot3dwrapper.h

    PlotTypes/PolarPlots/polarlinewrapper.cpp
    PlotTypes/PolarPlots/polarlinewrapper.h
    PlotTypes/PolarPlots/polarscatterwrapper.cpp
    PlotTypes/PolarPlots/polarscatterwrapper.h
    PlotTypes/PolarPlots/polarhistwrapper.cpp
    PlotTypes/PolarPlots/polarhistwrapper.h

    PlotTypes/VectorFields/quiverwrapper.h
    PlotTypes/VectorFields/quiverwrapper.cpp

    PlotTypes/Surfaces/surfacewrapper.cpp
    PlotTypes/Surfaces/surfacewrapper.h

    PlotTypes/Contour/contourwrapper.cpp
    PlotTypes/Contour/contourwrapper.h

    PlotTypes/Images/imagewrapper.cpp
    PlotTypes/Images/imagewrapper.h

    PlotTypes/graph/graphwrapper.cpp
    PlotTypes/graph/graphwrapper.h
)

target_link_libraries(cjmat PUBLIC matplot)
