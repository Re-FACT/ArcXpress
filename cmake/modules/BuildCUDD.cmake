# BuildCUDD.cmake
#
# Builds CUDD 3.0.0 at configure time and points OpenSTA at it.
# Include this BEFORE add_subdirectory(<OpenSTA>):
#
#   include(cmake/BuildCUDD.cmake)
#   add_subdirectory(external/OpenSTA)
#
# Optional input:
#   CUDD_SOURCE_DIR  CUDD submodule (default: <project>/external/cudd).
#                    If it has no sources, CUDD is cloned from GitHub.
# Output (cache variables):
#   CUDD_DIR         CUDD install prefix
#   CUDD_LIB         full path to libcudd.a
#
# Needs: sh, make, autoconf, automake, libtool, a C/C++ compiler
#        (and git if the submodule is absent). CMake 3.19 or newer.

include_guard(GLOBAL)

set(CUDD_SOURCE_DIR "${PROJECT_SOURCE_DIR}/thirdparty/cudd"
    CACHE PATH "CUDD source directory")

set(_cudd_work    "${PROJECT_BINARY_DIR}/cudd-src")
set(_cudd_prefix  "${PROJECT_BINARY_DIR}/cudd-install")
set(_cudd_library "${_cudd_prefix}/lib/libcudd.a")

if(NOT EXISTS "${_cudd_library}")
  find_program(CUDD_SH_EXE   NAMES sh bash   REQUIRED)
  find_program(CUDD_MAKE_EXE NAMES make gmake REQUIRED)

  # Always build a copy: autoreconf would otherwise modify the submodule
  file(REMOVE_RECURSE "${_cudd_work}")
  if(EXISTS "${CUDD_SOURCE_DIR}/configure.ac")
    file(COPY "${CUDD_SOURCE_DIR}/" DESTINATION "${_cudd_work}"
         PATTERN ".git" EXCLUDE)
  else()
    find_package(Git REQUIRED)
    execute_process(
      COMMAND "${GIT_EXECUTABLE}" clone --branch 3.0.0 --depth 1
              https://github.com/cuddorg/cudd.git "${_cudd_work}"
      COMMAND_ERROR_IS_FATAL ANY)
  endif()

  include(ProcessorCount)
  ProcessorCount(_cudd_jobs)
  if(_cudd_jobs EQUAL 0)
    set(_cudd_jobs 4)
  endif()

  set(_cudd_host "")
  if(MINGW)
    set(_cudd_host "--build=x86_64-w64-mingw32")
  endif()

  message(STATUS "Building CUDD (first configure only)")
  execute_process(
    COMMAND "${CUDD_SH_EXE}" -c "autoreconf -fi && ./configure --prefix='${_cudd_prefix}' --enable-silent-rules ${_cudd_host} CFLAGS='-std=gnu17 -O2' CXXFLAGS='-O2' && '${CUDD_MAKE_EXE}' -j${_cudd_jobs} && '${CUDD_MAKE_EXE}' install"
    WORKING_DIRECTORY "${_cudd_work}"
    COMMAND_ERROR_IS_FATAL ANY)
endif()

# Force OpenSTA to use this build, not a system-wide CUDD
set(CUDD_DIR "${_cudd_prefix}"  CACHE PATH     "CUDD install prefix" FORCE)
set(CUDD_LIB "${_cudd_library}" CACHE FILEPATH "CUDD library"        FORCE)
