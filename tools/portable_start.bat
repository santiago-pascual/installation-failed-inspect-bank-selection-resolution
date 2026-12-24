@echo off
setlocal
set "VENV=%LOCALAPPDATA%\BlakModTools\venv"
set "PY=%VENV%\Scripts\python.exe"
if exist "%PY%" goto deps
py -3 -c "import sys; assert sys.version_info >= (3,10)" >nul 2>&1
if errorlevel 1 goto python
py -3 -m venv "%VENV%"
if errorlevel 1 goto error
goto deps
:python
python -c "import sys; assert sys.version_info >= (3,10)" >nul 2>&1
if errorlevel 1 (
  echo Install Python 3.10 or newer for Windows, including pip and Tcl/Tk.
  echo https://www.python.org/downloads/windows/
  pause
  exit /b 1
)
python -m venv "%VENV%"
if errorlevel 1 goto error
:deps
"%PY%" -c "import imageio_ffmpeg, numpy, tkinter" >nul 2>&1
if not errorlevel 1 goto run
echo Installing required packages...
"%PY%" -m pip install imageio-ffmpeg numpy
if errorlevel 1 goto error
:run
if /i "%~1"=="send" goto send
if /i "%~1"=="receive" goto receive
goto error
:send
"%PY%" -u "%~dp0pc_to_vr04.py" --capture gdigrab --encoder libx265 --fps 30 --bitrate 6 --resolution 720
goto done
:receive
"%PY%" -u "%~dp0viewer_live.py" "%~dp0.."
:done
if errorlevel 1 echo Stream stopped with an error. Check the message above.
pause
exit /b
:error
echo Setup failed. Check Python and your internet connection.
pause
exit /b 1
