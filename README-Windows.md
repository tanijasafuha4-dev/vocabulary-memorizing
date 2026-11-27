# 闪学习 ShanXueXi — Windows desktop build pack

This pack contains the fixed project source (`source/`) and a one-click build script.
A Windows .exe cannot be cross-built from the Linux build machine that produced the
Android APK, so the Windows app is built on your own ThinkBook with this script.

## Steps
1. Make sure Python 3 is installed (python.org, tick "Add to PATH").
2. Double-click `build-windows.bat` (v2).
3. The script downloads Qt 6.5.3 (first run only, reused afterwards) plus the
   MinGW 13.1 compiler (`tools_mingw1310`), compiles the project into a fresh
   `build-win` folder, and collects the runtime DLLs with windeployqt.

## v2 fix (2026-11-23)
- v1 asked aqt for `tools_mingw1120`, which no longer exists in Qt's tool
  repository (verified with `aqt list-tool windows desktop`: only
  `tools_mingw1310`, `tools_mingw90`, `tools_mingw81`, `tools_mingw1510`, etc.
  are listed), so the compiler never downloaded and CMake had no compiler.
  v2 uses `tools_mingw1310` and verifies `g++.exe` exists before configuring.
- Qt 6.5.3 itself had already downloaded successfully under v1, so v2 reuses it.
4. The finished app appears in `ShanXueXi-Windows-App\` — run `ShanXueXi.exe` there.
   That whole folder is portable: copy it anywhere and it runs as-is.

## Note
- The source in this pack already includes the Qt 6 fix for `Main.qml`
  (fractional `font.pixelSize` values rounded to integers). Without that fix the
  app window fails to load under Qt 6.
- Alternative: open `source/CMakeLists.txt` in Qt Creator with a Desktop Qt 6 kit
  and press Run — same result.
