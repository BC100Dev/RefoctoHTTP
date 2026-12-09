function(CollectSourcesByPattern OutVar)
    file(GLOB_RECURSE SOURCE_FILES
            CONFIGURE_DEPENDS
            ${ARGN}
    )
    set("${OutVar}" ${SOURCE_FILES} PARENT_SCOPE)
endfunction()

function(CollectSources RootDir OutVar)
    CollectSourcesByPattern(${OutVar} "${RootDir}/*.cpp"
            "${RootDir}/*.hpp"
            "${RootDir}/*.c"
            "${RootDir}/*.h"
            "${RootDir}/*.cc"
            "${RootDir}/*.cuh"
            "${RootDir}/**/*.cpp"
            "${RootDir}/**/*.hpp"
            "${RootDir}/**/*.c"
            "${RootDir}/**/*.h"
            "${RootDir}/**/*.cc"
            "${RootDir}/**/*.cuh")
endfunction()

function(CollectJavaSources RootDir OutVar)
    CollectSourcesByPattern(${OutVar} "${RootDir}/*.java")
endfunction()

function(DisableBionicFortify TARGET_NAME)
    if (NOT APP_TARGETS_ANDROID)
        return()
    endif ()

    target_link_options(${TARGET_NAME} PRIVATE "-Wl,--allow-shlib-undefined")
endfunction()

function(SetTargetOutputDir TARGET DIR)
    set_target_properties(${TARGET} PROPERTIES
            RUNTIME_OUTPUT_DIRECTORY "${DIR}"
            LIBRARY_OUTPUT_DIRECTORY "${DIR}"
            ARCHIVE_OUTPUT_DIRECTORY "${DIR}"
    )
endfunction()

function(SetRpathValue TARGET)
    set(RPATH_VAL "$ORIGIN:$ORIGIN/libs:$ORIGIN/lib:$ORIGIN/../lib:$ORIGIN/../libs")
    if (APP_SYSTEM_TARGET STREQUAL "Android" OR APP_TARGETS_ANDROID OR ANDROID)
        set(RPATH_VAL "${RPATH_VAL}:/data/data/com.termux/files/usr/lib")
    endif ()
    set_target_properties(${TARGET} PROPERTIES
            BUILD_WITH_INSTALL_RPATH TRUE
            INSTALL_RPATH "${RPATH_VAL}"
            BUILD_RPATH "${RPATH_VAL}"
            INSTALL_RPATH_USE_LINK_PATH FALSE)
endfunction()