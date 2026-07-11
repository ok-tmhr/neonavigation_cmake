

macro(neonavigation_generate_interfaces)

    find_package(rosidl_default_generators REQUIRED)

    rosidl_generate_interfaces(${PROJECT_NAME}
        ${ARGN}
        DEPENDENCIES ${${PROJECT_NAME}_BUILD_DEPENDS}
    )

    ament_export_dependencies(rosidl_default_runtime)

endmacro()
