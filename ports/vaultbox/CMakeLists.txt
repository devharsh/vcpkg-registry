cmake_minimum_required(VERSION 3.16)
project(vaultbox VERSION "${VAULTBOX_VERSION}" LANGUAGES CXX)

include(CMakePackageConfigHelpers)
find_package(cryptopp CONFIG REQUIRED)

add_library(vaultbox STATIC VaultBox/lib.cpp)
target_compile_features(vaultbox PUBLIC cxx_std_17)
target_include_directories(vaultbox PUBLIC "$<INSTALL_INTERFACE:include>")
target_link_libraries(vaultbox PUBLIC cryptopp::cryptopp)

install(FILES VaultBox/lib.hpp DESTINATION include/vaultbox)
install(TARGETS vaultbox EXPORT vaultbox-targets ARCHIVE DESTINATION lib)
install(EXPORT vaultbox-targets NAMESPACE vaultbox:: DESTINATION share/vaultbox)

file(WRITE "${CMAKE_CURRENT_BINARY_DIR}/vaultbox-config.cmake"
"include(CMakeFindDependencyMacro)
find_dependency(cryptopp CONFIG)
include(\"\${CMAKE_CURRENT_LIST_DIR}/vaultbox-targets.cmake\")
")
write_basic_package_version_file("${CMAKE_CURRENT_BINARY_DIR}/vaultbox-config-version.cmake" COMPATIBILITY SameMajorVersion)
install(FILES "${CMAKE_CURRENT_BINARY_DIR}/vaultbox-config.cmake"
              "${CMAKE_CURRENT_BINARY_DIR}/vaultbox-config-version.cmake" DESTINATION share/vaultbox)
