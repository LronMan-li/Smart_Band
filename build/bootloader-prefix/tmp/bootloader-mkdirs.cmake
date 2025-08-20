# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "E:/ESP32_IDF/Container_Directory/v5.2.5/esp-idf/components/bootloader/subproject")
  file(MAKE_DIRECTORY "E:/ESP32_IDF/Container_Directory/v5.2.5/esp-idf/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader"
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix"
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/tmp"
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/src/bootloader-stamp"
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/src"
  "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "E:/Code/ESP32/IDF/Smart_Band/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
