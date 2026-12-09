set(CM_PROJECT_NAME "RefoctoHTTP")

if (CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    cmake_minimum_required(VERSION 3.25)
    project(${CM_PROJECT_NAME})
elseif (NOT PROJECT_NAME)
    project(${CM_PROJECT_NAME})
endif ()

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 23)

function(VerifyModulePresentAndLoad ModulePath)
    if (NOT EXISTS "${ModulePath}/SourceInfo.cmake")
        message(FATAL_ERROR "Directory ${ModulePath} not found, was expected to have source code tree provided. Please make sure you have the codebase up to date and try again.")
        return()
    endif ()

    set(PROJECT_MODULE_ROOT "${ModulePath}")
    include("${ModulePath}/SourceInfo.cmake")

    message(STATUS "Project Index successful: ${PROJECT_MODULE_ROOT}")
endfunction()



if (NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/CM_Config")
    message(FATAL_ERROR "CMake config directory for ${CMAKE_PROJECT_NAME} not found")
    return()
endif ()

file(GLOB CM_CONFIG_FILES "${CMAKE_CURRENT_SOURCE_DIR}/CM_Config/*.cmake")
foreach (CM_CONFIG_FILE ${CM_CONFIG_FILES})
    include("${CM_CONFIG_FILE}")
endforeach ()

VerifyModulePresentAndLoad("${CMAKE_CURRENT_SOURCE_DIR}/ServerCore")
VerifyModulePresentAndLoad("${CMAKE_CURRENT_SOURCE_DIR}/ServerNative")