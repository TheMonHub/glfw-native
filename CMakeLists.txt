cmake_minimum_required(VERSION 3.15)

project(GlfwNative
        DESCRIPTION "Native shared library of GLFW intended to be used with FFI."
        HOMEPAGE_URL https://github.com/TheMonHub/glfw-native
        LANGUAGES C
)

option(INSTALL "" OFF)

include(FetchContent)

set(BUILD_SHARED_LIBS ON CACHE BOOL "" FORCE)

set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
if(DEFINED ENV{TERMUX_VERSION})
    set(HAVE_MEMFD_CREATE OFF CACHE BOOL "" FORCE)
    set(CMAKE_SYSTEM_NAME "Linux")
endif()

FetchContent_Declare(
        glfw
        GIT_REPOSITORY https://github.com/glfw/glfw.git
        GIT_TAG        3.4
)
FetchContent_MakeAvailable(glfw)

if(DEFINED ENV{TERMUX_VERSION})
    target_link_libraries(glfw PRIVATE m)
endif()

set_target_properties(glfw PROPERTIES
        PREFIX ""
        NO_SONAME ON
)

if(INSTALL)
    install(TARGETS glfw
            LIBRARY DESTINATION ${INST_LIBDIR}
            RUNTIME DESTINATION ${INST_LIBDIR}
    )
    install(DIRECTORY lua/
            DESTINATION ${INST_LUADIR}
    )
endif()
