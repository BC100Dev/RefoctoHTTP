find_package(Java REQUIRED COMPONENTS Development)
include(UseJava)

CollectJavaSources("${PROJECT_MODULE_ROOT}/src" MainSources)
add_jar(RefoctoHTTP SOURCES ${MainSources} GENERATE_NATIVE_HEADERS OUTPUT_NAME RefoctoHTTP)