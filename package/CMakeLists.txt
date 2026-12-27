# The package st430-14-simulator: the reference sources of the simulator (../src) installed as data under share/, with a
# versioned config file, so that a repository that compares its own code against them finds them with
# find_package(st430-14-simulator 1.0.0 CONFIG). A project of its own, apart from the simulator build (which needs
# Boost and an installed asdcplib): nothing is compiled here.
#   cmake -S package -B <build folder> -DCMAKE_INSTALL_PREFIX=<prefix> && cmake --install <build folder>
cmake_minimum_required(VERSION 3.28)
project(st430-14-simulator VERSION 1.0.0 LANGUAGES NONE)

include(CMakePackageConfigHelpers)
install(DIRECTORY ${PROJECT_SOURCE_DIR}/../src/ DESTINATION share/st430-14-simulator/src FILES_MATCHING
        PATTERN "*.cpp" PATTERN "*.h" PATTERN "*.hpp")
write_basic_package_version_file(${CMAKE_CURRENT_BINARY_DIR}/st430-14-simulatorConfigVersion.cmake
  COMPATIBILITY SameMajorVersion)
install(FILES st430-14-simulatorConfig.cmake ${CMAKE_CURRENT_BINARY_DIR}/st430-14-simulatorConfigVersion.cmake
        DESTINATION lib/cmake/st430-14-simulator)
