@echo off
rem Project-local Zig toolchain wrapper.
rem
rem Pins the Zig release vendored under toolchain\zig\<version> and points every
rem child process (build runner, tests, col6forge-cc, runners) at it, so builds
rem never depend on PATH, zvm, winget, or another Zig installation.
rem
rem Usage:  .\zig.cmd build check -j1
rem Restore: powershell -NoProfile -File scripts\bootstrap-toolchain.ps1
setlocal

set "ROOT=%~dp0"
set "ZIG_HOME=%ROOT%toolchain\zig\0.16.0"

if not exist "%ZIG_HOME%\zig.exe" (
    echo [zig.cmd] vendored Zig toolchain is missing: "%ZIG_HOME%\zig.exe" 1>&2
    echo [zig.cmd] restore it with: powershell -NoProfile -File "%ROOT%scripts\bootstrap-toolchain.ps1" 1>&2
    exit /b 127
)

rem Put the pinned compiler first on PATH so plain "zig" subprocesses use it too.
set "PATH=%ZIG_HOME%;%PATH%"
set "ZIG_EXE=%ZIG_HOME%\zig.exe"
set "COL6FORGE_ZIG_EXE=%ZIG_HOME%\zig.exe"
set "ZIG_LIB_DIR=%ZIG_HOME%\lib"

rem Keep build caches inside the checkout; other Zig versions then cannot poison them.
set "ZIG_LOCAL_CACHE_DIR=%ROOT%.zig-cache"
set "ZIG_GLOBAL_CACHE_DIR=%ROOT%.zig-global-cache"

"%ZIG_HOME%\zig.exe" %*
exit /b %ERRORLEVEL%
