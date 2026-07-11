macro(neonavigation_target_include_directories target)
  cmake_parse_arguments(ARG "INTERFACE;PUBLIC" "" "" ${ARGN})
  if(ARG_INTERFACE OR ARG_PUBLIC)
    target_include_directories(
      ${target} ${ARGN}
      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
      $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
    )
  else()
    target_include_directories(${target}
      ${ARGN} ${CMAKE_CURRENT_SOURCE_DIR}/include)
  endif()
endmacro()
