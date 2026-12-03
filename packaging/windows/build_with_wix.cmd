@echo off
setlocal
cd /d "%~dp0\..\.."
if exist "tools\wix\candle.exe" set "PATH=%CD%\tools\wix;%PATH%"
if not exist "dist\helloworld_Karim_Assi.exe" (
    echo Missing dist\helloworld_Karim_Assi.exe
    exit /b 1
)
if not exist "build\windows" mkdir "build\windows"
candle.exe -arch x64 -out "build\windows\helloworld.wixobj" "packaging\windows\helloworld.wxs"
if errorlevel 1 exit /b 1
light.exe -out "dist\helloworld_Karim_Assi.msi" "build\windows\helloworld.wixobj"
if errorlevel 1 exit /b 1
echo Built dist\helloworld_Karim_Assi.msi
