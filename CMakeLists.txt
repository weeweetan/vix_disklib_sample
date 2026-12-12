cmake_minimum_required(VERSION 3.9)
project(vix_disklib_sample LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(VIX_DISKLIB_ROOT "" CACHE PATH
    "Root directory of the VMware VDDK distribution")
if(NOT VIX_DISKLIB_ROOT)
    message(FATAL_ERROR
        "VIX_DISKLIB_ROOT is not set. Configure with "
        "-DVIX_DISKLIB_ROOT=/path/to/vmware-vix-disklib-distrib")
endif()

find_path(VIX_DISKLIB_INCLUDE_DIR
    NAMES vixDiskLib.h
    PATHS "${VIX_DISKLIB_ROOT}"
    PATH_SUFFIXES include
    NO_DEFAULT_PATH)
find_library(VIX_DISKLIB_LIBRARY
    NAMES vixDiskLib libvixDiskLib
    PATHS "${VIX_DISKLIB_ROOT}"
    PATH_SUFFIXES lib64 lib
    NO_DEFAULT_PATH)

if(NOT VIX_DISKLIB_INCLUDE_DIR)
    message(FATAL_ERROR
        "Could not find vixDiskLib.h below ${VIX_DISKLIB_ROOT}/include")
endif()
if(NOT VIX_DISKLIB_LIBRARY)
    message(FATAL_ERROR
        "Could not find the VDDK vixDiskLib library below "
        "${VIX_DISKLIB_ROOT}/lib64 or ${VIX_DISKLIB_ROOT}/lib")
endif()

add_executable(vix_disklib_sample vixDiskLibSample.cpp)
target_include_directories(vix_disklib_sample PRIVATE
    "${VIX_DISKLIB_INCLUDE_DIR}")
target_link_libraries(vix_disklib_sample PRIVATE
    "${VIX_DISKLIB_LIBRARY}")

# Keep local Unix runs working without a global linker configuration.
if(UNIX)
    get_filename_component(VIX_DISKLIB_LIBRARY_DIR
        "${VIX_DISKLIB_LIBRARY}" DIRECTORY)
    set_target_properties(vix_disklib_sample PROPERTIES
        BUILD_RPATH "${VIX_DISKLIB_LIBRARY_DIR}")
endif()
