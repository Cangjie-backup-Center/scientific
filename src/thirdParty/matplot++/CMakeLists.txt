cmake_minimum_required(VERSION 3.15)
project(CJ_MATPLOT CXX C)

include(FetchContent)
FetchContent_Declare(matplotplusplus
        GIT_REPOSITORY https://gitee.com/megumin-h/matplotplusplus
        GIT_TAG origin/master)

set (CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIC -O2")
set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fPIC -O2")

FetchContent_GetProperties(matplotplusplus)
if(NOT matplotplusplus_POPULATED)
    FetchContent_Populate(matplotplusplus)
    add_subdirectory(${matplotplusplus_SOURCE_DIR} ${matplotplusplus_BINARY_DIR} EXCLUDE_FROM_ALL)
endif()

file(GLOB_RECURSE srcs PlotTypes/*.cpp PlotTypes/*.h)

add_library(cjmat SHARED
    ${srcs}
)

target_link_libraries(cjmat PUBLIC matplot)
