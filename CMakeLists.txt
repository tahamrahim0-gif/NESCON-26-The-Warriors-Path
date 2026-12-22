cmake_minimum_required(VERSION 3.14)
project(PathExplorer CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()

# Uses an installed raylib if found, otherwise downloads and builds it (static).
find_package(raylib 5.0 QUIET)
if(NOT raylib_FOUND)
  include(FetchContent)
  FetchContent_Declare(raylib
    GIT_REPOSITORY https://github.com/raysan5/raylib.git
    GIT_TAG 5.5
    GIT_SHALLOW TRUE)
  set(BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
  FetchContent_MakeAvailable(raylib)
endif()

add_executable(PathExplorer src/main.cpp)
target_link_libraries(PathExplorer raylib)

# Bundle the C++ runtime into the exe (no libstdc++/libgcc/winpthread DLLs needed)
if(MINGW)
  target_link_options(PathExplorer PRIVATE -static -static-libgcc -static-libstdc++)
endif()

# Copy asset folders next to the exe (only the ones that exist)
foreach(dir assets GAMEEE critters floor1 floor2 npc store)
  if(EXISTS "${CMAKE_SOURCE_DIR}/${dir}")
    add_custom_command(TARGET PathExplorer POST_BUILD
      COMMAND ${CMAKE_COMMAND} -E copy_directory
              "${CMAKE_SOURCE_DIR}/${dir}" "$<TARGET_FILE_DIR:PathExplorer>/${dir}")
  endif()
endforeach()

# Copy single files next to the exe
foreach(f main.png logo.jpg intro.mpg)
  if(EXISTS "${CMAKE_SOURCE_DIR}/${f}")
    add_custom_command(TARGET PathExplorer POST_BUILD
      COMMAND ${CMAKE_COMMAND} -E copy_if_different
              "${CMAKE_SOURCE_DIR}/${f}" "$<TARGET_FILE_DIR:PathExplorer>/${f}")
  endif()
endforeach()
