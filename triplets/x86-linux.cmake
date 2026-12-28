set(VCPKG_TARGET_ARCHITECTURE x86)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CMAKE_SYSTEM_NAME Linux)
set(VCPKG_BUILD_TYPE release)
# The assembly code of x264 needs it: only processors from before 2005 or so lack it
set(VCPKG_C_FLAGS "-msse2")
set(VCPKG_CXX_FLAGS "-msse2")
