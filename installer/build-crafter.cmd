@echo off
rem ===========================================================================
rem  build-crafter.cmd  ?  ?????? Crafter??????????
rem
rem  ?????????? VER??? Qt ??/?????? SRC?
rem  ????????? build-installer.cmd ? Build-Installer.ps1?
rem ===========================================================================
setlocal
chcp 65001 >nul 2>&1

set "VER=0.2.1"
set "SRC=%~dp0..\build\Desktop_Qt_6_10_1_MinGW_64_bit-Release\beta %VER%"
set "ICO=%~dp0crafter.ico"

if not exist "%SRC%\" (
    echo [??] ??????????
    echo        %SRC%
    echo        ?? Qt Creator ? Release ????????????????????? SRC?
    pause
    exit /b 1
)

echo.
echo   ?? Crafter %VER% ???...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Build-Installer.ps1" ^
    -SourceDir "%SRC%" ^
    -IconFile "%ICO%" ^
    -AppName "Crafter" ^
    -AppVersion "%VER%" ^
    -AppId "94E22B54-079B-4B75-9F51-CBC3791F90F8" ^
    -AppUrl "https://github.com/hyDoDyh/Crafter-Launcher" ^
    -OutputName "Crafter-Setup-%VER%"

set "RC=%ERRORLEVEL%"
echo.
if not "%RC%"=="0" (
    echo [??] ??? %RC%
) else (
    echo [??] installer\Output\Crafter-Setup-%VER%.exe
)
pause
exit /b %RC%
