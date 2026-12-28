# vcpkg port for VaultBox (C++ library, depends on Crypto++).
# VaultBox has no CMake build of its own, so the port brings a small CMakeLists.txt.
# It compiles lib.cpp into a static library and exports the target vaultbox::vaultbox.
vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO devharsh/VaultBox
    REF c18963c5f1d8ea60097985b3be7333ac48480956        # release 2.0.0
    SHA512 de62a712f167f910ad8a67d1a2904d155244aa9ba018ca5967dca79396d011dfb72162693580649ab7bb683903e135f6d5e5962b4ea65c3577d2c0646e1c8dbc
    HEAD_REF main
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS "-DVAULTBOX_VERSION=${VERSION}"
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
