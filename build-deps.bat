@echo off

where /q msbuild || (echo msbuild not found & goto :eof)
where /q cmake || (echo cmake not found & goto :eof)

set curdir=%~dp0
set curdir=%curdir:~0,-1%

:: -- build zlib ---------------------------------------------------------------

cmake -S "%curdir%\deps\zlib" ^
      -B "%curdir%\deps\zlib\build" ^
      -G "Visual Studio 18 2026" ^
      -D CMAKE_MSVC_RUNTIME_LIBRARY="MultiThreaded$<$<CONFIG:Debug>:Debug>" ^
      -D ZLIB_BUILD_TESTING=OFF ^
      -D ZLIB_BUILD_SHARED=OFF ^
      -D ZLIB_INSTALL=OFF ^
    || goto :eof

cmake --build "%curdir%\deps\zlib\build" --config Debug || goto :eof
cmake --build "%curdir%\deps\zlib\build" --config Release || goto :eof

:: -- build libssh2 ------------------------------------------------------------

cmake -S "%curdir%\deps\libssh2" ^
      -B "%curdir%\deps\libssh2\build" ^
      -G "Visual Studio 18 2026" ^
      -D CMAKE_MSVC_RUNTIME_LIBRARY="MultiThreaded$<$<CONFIG:Debug>:Debug>" ^
      -D BUILD_SHARED_LIBS=OFF ^
      -D LIBSSH2_DISABLE_INSTALL=ON ^
      -D LIBSSH2_BUILD_DOCS=OFF ^
      -D BUILD_EXAMPLES=OFF ^
      -D BUILD_TESTING=OFF ^
      -D CRYPTO_BACKEND=WinCNG ^
      -D ENABLE_ECDSA_WINCNG=ON ^
      -D ENABLE_ZLIB_COMPRESSION=ON ^
      -D ZLIB_INCLUDE_DIR="%curdir%\deps\zlib" ^
      -D ZLIB_LIBRARY_DEBUG="%curdir%\deps\zlib\build\Debug\zsd.lib" ^
      -D ZLIB_LIBRARY_RELEASE="%curdir%\deps\zlib\build\Release\zs.lib" ^
      || goto :eof

cmake --build "%curdir%\deps\libssh2\build" --config Debug || goto :eof
cmake --build "%curdir%\deps\libssh2\build" --config Release || goto :eof
