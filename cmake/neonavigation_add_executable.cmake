
macro(neonavigation_add_executable target)

  cmake_parse_arguments(ARG "HAS_HEADER" "" "LIBRARIES" ${ARGN})

  add_executable(${target} ${ARG_UNPARSED_ARGUMENTS})

  if(ARG_HAS_HEADER)
    neonavigation_target_include_directories(${target} PRIVATE)
  endif()

  if(ARG_LIBRARIES)
    neonavigation_target_link_libraries(${target} ${ARG_LIBRARIES})
  endif()

  list(APPEND ${PROJECT_NAME}_EXECUTABLES ${target})

endmacro()