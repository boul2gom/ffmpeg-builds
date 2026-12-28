set(VCPKG_TARGET_ARCHITECTURE x86)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CMAKE_SYSTEM_NAME Linux)
set(VCPKG_BUILD_TYPE release)
# Every x86 processor since 2005 or so has it
set(VCPKG_C_FLAGS "-msse2")
set(VCPKG_CXX_FLAGS "-msse2")
# Otherwise x264 looks at the machine that builds it, and assembles 64-bit code
if(PORT STREQUAL "x264")
  set(VCPKG_MAKE_BUILD_TRIPLET "--host=i686-linux-gnu")
endif()

# libass only needs the main library
if(PORT STREQUAL "harfbuzz")
  set(VCPKG_MESON_CONFIGURE_OPTIONS -Dutilities=disabled -Dsubset=disabled -Draster=disabled -Dvector=disabled -Dgpu=disabled)
endif()
