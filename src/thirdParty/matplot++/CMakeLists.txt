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
    lineplotwrapper.cpp
    lineplotwrapper.h
    histwrapper.cpp
    histwrapper.h
    lineplot3dwrapper.cpp
    lineplot3dwrapper.h
    scatterwrapper.cpp
    scatterwrapper.h
    areawrapper.cpp
    areawrapper.h
    stairswrapper.cpp
    stairswrapper.h
)

target_link_libraries(cjmat PUBLIC matplot)
