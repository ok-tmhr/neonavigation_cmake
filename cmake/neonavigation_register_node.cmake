
macro(neonavigation_register_node target)

  find_package(rclcpp_components REQUIRED)
  cmake_parse_arguments(ARG "" "PLUGIN;EXECUTABLE" "LIBRARIES" ${ARGN})

  set(_libs rclcpp::rclcpp rclcpp_components::component ${ARG_LIBRARIES})
  neonavigation_add_library(${target} ${ARG_UNPARSED_ARGUMENTS} LIBRARIES ${_libs})

  rclcpp_components_register_node(${target} PLUGIN ${ARG_PLUGIN} EXECUTABLE ${ARG_EXECUTABLE})
endmacro()