# The reference sources of the ST 430-14 simulator, installed as data by the "sources" component of CMakeLists.txt.
# find_package(st430-14-simulator) sets st430-14-simulator_SOURCE_DIR to the installed src/ folder; a consumer compiles the
# files it needs from there (the simulator is a reference to compare against, not a library to link).
get_filename_component(st430-14-simulator_SOURCE_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../share/st430-14-simulator/src" ABSOLUTE)
if(NOT EXISTS "${st430-14-simulator_SOURCE_DIR}")
  set(st430-14-simulator_FOUND FALSE)
  set(st430-14-simulator_NOT_FOUND_MESSAGE "The installed sources are missing: ${st430-14-simulator_SOURCE_DIR}")
endif()
