set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CRT_LINKAGE static)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CMAKE_SYSTEM_NAME MinGW)
set(VCPKG_BUILD_TYPE release)
# To find the compiler. A new version of it builds everything again, a new path does not
set(VCPKG_ENV_PASSTHROUGH_UNTRACKED PATH)

# libass only needs the main library
if(PORT STREQUAL "harfbuzz")
  set(VCPKG_MESON_CONFIGURE_OPTIONS -Dutilities=disabled -Dsubset=disabled -Draster=disabled -Dvector=disabled -Dgpu=disabled)
endif()
