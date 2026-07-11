macro(neonavigation_package)

  cmake_parse_arguments(ARG "EXPORT_TARGETS" "" "INSTALL_TO_SHARE" ${ARGN})

  if(${PROJECT_NAME}_LIBRARIES)
    install(
      TARGETS ${${PROJECT_NAME}_LIBRARIES}
      EXPORT export_${PROJECT_NAME}
      ARCHIVE DESTINATION lib
      LIBRARY DESTINATION lib
      RUNTIME DESTINATION bin)
    if(ARG_EXPORT_TARGETS)
      install(
        DIRECTORY include
        DESTINATION include/${PROJECT_NAME}
      )
      ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET)
      ament_export_dependencies(${${PROJECT_NAME}_BUILD_DEPENDS})
    endif()
  endif()

  if(${PROJECT_NAME}_EXECUTABLES)
    install(
      TARGETS ${${PROJECT_NAME}_EXECUTABLES}
      DESTINATION lib/${PROJECT_NAME}
    )
  endif()

  if(ARG_INSTALL_TO_SHARE)
    install(
      DIRECTORY ${ARG_INSTALL_TO_SHARE}
      DESTINATION share/${PROJECT_NAME}
    )
  endif()

  ament_package(${ARG_UNPARSED_ARGUMENTS})

endmacro()
