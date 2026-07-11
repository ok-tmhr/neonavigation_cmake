macro(neonavigation_add_library target)

  cmake_parse_arguments(ARG "HAS_HEADER" "" "LIBRARIES" ${ARGN})

  add_library(${target} ${ARG_UNPARSED_ARGUMENTS})

  cmake_parse_arguments(KEY "INTERFACE;SHARED;PRIVATE" "" "" ${ARGN})
  if(KEY_INTERFACE)
    neonavigation_target_include_directories(${target} INTERFACE)
    if(ARG_LIBRARIES)
      neonavigation_target_link_libraries(${target} INTERFACE ${ARG_LIBRARIES})
    endif()
  endif()
  if(ARG_HAS_HEADER)
    if(KEY_SHARED)
      neonavigation_target_include_directories(${target} PUBLIC)
    else()
      neonavigation_target_include_directories(${target} ${KEY_PRIVATE})
    endif()
  endif()

  if(ARG_LIBRARIES AND NOT KEY_INTERFACE)
    neonavigation_target_link_libraries(${target} ${ARG_LIBRARIES})
  endif()

  list(APPEND ${PROJECT_NAME}_LIBRARIES ${target})

endmacro()
