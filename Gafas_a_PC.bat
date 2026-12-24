@echo off
setlocal
set "TOOLS=%~dp0tools"
if not exist "%TOOLS%\portable_start.bat" set "TOOLS=%~dp0BlakModPortable\tools"
if not exist "%TOOLS%\portable_start.bat" (
  echo Missing BlakModPortable tools folder. Extract the complete portable ZIP.
  pause
  exit /b 1
)
call "%TOOLS%\portable_start.bat" receive
exit /b %errorlevel%
