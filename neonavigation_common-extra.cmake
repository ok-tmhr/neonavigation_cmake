if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 17)
  set(CMAKE_CXX_STANDARD_REQUIRED ON)
endif()

if(NOT CMAKE_CXX_EXTENSIONS)
  set(CMAKE_CXX_EXTENSIONS OFF)
endif()

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic -Werror -Wshadow)
endif()

# Binary installed pcl provided by Linux distro is built with -march=native
# which causes a lot of compatibility problems.
# Define PCL_NO_PRECOMPILE to disable using the binary version.
add_definitions(-DPCL_NO_PRECOMPILE)

find_package(ament_cmake_ros QUIET REQUIRED)

include(${neonavigation_cmake_DIR}/neonavigation_find_build_dependencies.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_find_test_dependencies.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_add_executable.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_add_library.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_register_node.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_package.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_generate_interfaces.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_target_link_library.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_target_include_directories.cmake)
include(${neonavigation_cmake_DIR}/neonavigation_add_gtest.cmake)





