@echo off
chcp 65001 >nul
setlocal
cd /d %~dp0
echo ============================================================
echo  ShanXueXi - Windows one-click build (v4)
echo  All paths are quoted, so folders with spaces (for
echo  example a Windows username with a space) work fine.
echo ============================================================
where python >nul 2>nul
if errorlevel 1 ( echo [ERROR] Python not found. Install Python 3 from python.org first. & pause & exit /b 1 )
python -m pip install -q aqtinstall
if errorlevel 1 ( echo [ERROR] pip install aqtinstall failed. & pause & exit /b 1 )
if not exist "Qt\6.5.3\mingw_64\bin\qmake.exe" (
  python -m aqt install-qt windows desktop 6.5.3 win64_mingw -O Qt -m qtcharts
  if errorlevel 1 ( echo [ERROR] Qt download failed. & pause & exit /b 1 )
)
if not exist "Qt\Tools\mingw1310_64\bin\g++.exe" (
  python -m aqt install-tool windows desktop tools_mingw1310 -O Qt
  if errorlevel 1 ( echo [ERROR] MinGW compiler download failed. & pause & exit /b 1 )
)
if not exist "Qt\Tools\mingw1310_64\bin\g++.exe" ( echo [ERROR] g++.exe still missing after install-tool. & pause & exit /b 1 )
set CMAKE_EXE=cmake
where cmake >nul 2>nul
if errorlevel 1 (
  if not exist "Qt\Tools\CMake_64\bin\cmake.exe" (
    python -m aqt install-tool windows desktop tools_cmake -O Qt
    if errorlevel 1 ( echo [ERROR] CMake download failed. & pause & exit /b 1 )
  )
  set CMAKE_EXE=%CD%\Qt\Tools\CMake_64\bin\cmake.exe
)
set QTDIR=%CD%\Qt\6.5.3\mingw_64
set MINGW=%CD%\Qt\Tools\mingw1310_64
set PATH=%MINGW%\bin;%QTDIR%\bin;%PATH%
if exist build-win rmdir /s /q build-win
mkdir build-win
cd build-win
"%CMAKE_EXE%" "..\source" -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release "-DCMAKE_PREFIX_PATH=%QTDIR%" "-DCMAKE_C_COMPILER=%MINGW%\bin\gcc.exe" "-DCMAKE_CXX_COMPILER=%MINGW%\bin\g++.exe"
if errorlevel 1 ( echo [ERROR] CMake configure failed. & pause & exit /b 1 )
"%CMAKE_EXE%" --build . -j4
if errorlevel 1 ( echo [ERROR] Build failed. & pause & exit /b 1 )
cd ..
if exist ShanXueXi-Windows-App rmdir /s /q ShanXueXi-Windows-App
mkdir ShanXueXi-Windows-App
copy "build-win\ShanXueXi.exe" "ShanXueXi-Windows-App\"
"%QTDIR%\bin\windeployqt.exe" --qmldir "source\qml" "ShanXueXi-Windows-App\ShanXueXi.exe"
echo ============================================================
echo  DONE. Run ShanXueXi-Windows-App\ShanXueXi.exe
echo ============================================================
pause
